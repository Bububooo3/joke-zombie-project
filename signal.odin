package game

Signal :: struct {
	Name:        string,
	Fire:        proc(self: ^Signal),
	Connect:     proc(self: ^Signal, fxn: proc()),
	Connections: [dynamic]proc(),
}

MakeSignal :: proc(name: string) -> Signal {
	return Signal{
        Name = name,
        
        Fire = proc(self: ^Signal) {
			for fxn in self.Connections {
				if fxn == nil {continue}
				fxn()
			}
		},
        
        Connect = proc(self: ^Signal, fxn: proc()) {
			append(&self.Connections, fxn)
		},
    }
}

KillSignal :: proc(s: ^Signal) {
    delete(s.Connections)
}