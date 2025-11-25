LDFLAGS := "-s -w"

minesweeper: *.go game/*.go cmd/*.go
	CGO_ENABLED=1 go build -trimpath -ldflags $(LDFLAGS) -buildmode=pie .

clean:
	rm -f cobra-ebitengine-template