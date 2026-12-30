package order

import "fmt"

type Status string

const (
	StatusPendingPayment    Status = "pending_payment"
	StatusPendingAcceptance Status = "pending_acceptance"
	StatusAccepted          Status = "accepted"
	StatusCooking           Status = "cooking"
	StatusReady             Status = "ready"
	StatusCompleted         Status = "completed"
	StatusCanceled          Status = "canceled"
	StatusExpired           Status = "expired"
)

type PaymentMethod string

const (
	PaymentOnline  PaymentMethod = "online"
	PaymentInStore PaymentMethod = "in_store"
)

var transitions = map[Status][]Status{
	StatusPendingPayment:    {StatusPendingAcceptance, StatusCanceled},
	StatusPendingAcceptance: {StatusAccepted, StatusCanceled},
	StatusAccepted:          {StatusCooking, StatusCanceled},
	StatusCooking:           {StatusReady},
	StatusReady:             {StatusCompleted, StatusExpired},
	StatusCompleted:         {},
	StatusCanceled:          {},
	StatusExpired:           {},
}

func (s Status) CanTransitionTo(to Status) bool {
	for _, next := range transitions[s] {
		if next == to {
			return true
		}
	}
	return false
}

func InitialStatus(m PaymentMethod) (Status, error) {
	switch m {
	case PaymentOnline:
		return StatusPendingPayment, nil
	case PaymentInStore:
		return StatusPendingAcceptance, nil
	default:
		return "", fmt.Errorf("unknown payment method: %q", m)
	}
}
