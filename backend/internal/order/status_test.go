package order

import "testing"

func TestCanTransitionTo(t *testing.T) {
	tests := []struct {
		name string
		from Status
		to   Status
		want bool
	}{
		{"受付待ちから受付済へ進める", StatusPendingAcceptance, StatusAccepted, true},
		{"調理中は取消できない", StatusCooking, StatusCanceled, false},
		{"受付待ちからできあがり", StatusPendingAcceptance, StatusReady, false},
		{"受付済から取り消し", StatusAccepted, StatusCanceled, true},
		{"できあがりから受取期限切れ", StatusReady, StatusExpired, true},
		{"受け渡し済みから調理中", StatusCompleted, StatusCooking, false},
		{"キャンセルから受付待ち", StatusCanceled, StatusPendingAcceptance, false},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got := tt.from.CanTransitionTo(tt.to)
			if got != tt.want {
				t.Errorf("%s -> %s: got %v, want %v", tt.from, tt.to, got, tt.want)
			}
		})
	}
}
func TestInitialStatus(t *testing.T) {
	// 1. 見出し
	tests := []struct {
		name    string
		method  PaymentMethod
		want    Status
		wantErr bool
	}{
		// 2. データ
		{"事前決済は決済待ちから始まる", PaymentOnline, StatusPendingPayment, false},
		{"店頭払いは受付待ちから始まる", PaymentInStore, StatusPendingAcceptance, false},
		{"未知の支払い方法はエラー", PaymentMethod("cash"), "", true},
	}

	// 3. 1行ずつ試す
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got, err := InitialStatus(tt.method)
			if (err != nil) != tt.wantErr {
				t.Fatalf("err = %v, wantErr %v", err, tt.wantErr)
			}
			if got != tt.want {
				t.Errorf("got %v, want %v", got, tt.want)
			}
		})
	}
}
