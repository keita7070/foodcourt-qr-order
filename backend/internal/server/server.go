package server

import (
	"context"
	"errors"
	"fmt"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/keita7070/foodcourt-qr-order/backend/internal/api"
)

type Server struct {
	db *pgxpool.Pool
}

func New(db *pgxpool.Pool) *Server {
	return &Server{db: db}
}

func (s *Server) GetStoreMenu(ctx context.Context, req api.GetStoreMenuRequestObject) (api.GetStoreMenuResponseObject, error) {
	menu := api.StoreMenu{Items: []api.MenuItem{}}

	err := s.db.QueryRow(ctx, `SELECT id, name, is_supported, is_accepting FROM stores WHERE id = $1`, req.Id).Scan(&menu.Id, &menu.Name, &menu.IsSupported, &menu.IsAccepting)

	if errors.Is(err, pgx.ErrNoRows) {
		return api.GetStoreMenu404JSONResponse{Message: "店舗が見つかりません"}, nil
	}
	if err != nil {
		return nil, fmt.Errorf("店舗情報を取得できませんでした: %w", err)
	}
	return api.GetStoreMenu200JSONResponse(menu), nil
}
