-module(roadrunner_nova_test_req).
-moduledoc false.

-export([new/0, frame/2]).

-spec new() -> cowboy_req:req().
new() ->
    #{
        ref => test,
        pid => self(),
        streamid => 1,
        peer => {{127, 0, 0, 1}, 50000},
        sock => {{127, 0, 0, 1}, 8080},
        cert => undefined,
        method => ~"GET",
        version => 'HTTP/1.1',
        scheme => ~"http",
        host => ~"localhost",
        port => 8080,
        path => ~"/ws",
        qs => <<>>,
        headers => #{},
        has_body => false,
        body_length => 0
    }.

-spec frame(roadrunner_ws:opcode(), binary()) -> roadrunner_ws:frame().
frame(Opcode, Payload) ->
    #{fin => true, rsv1 => false, opcode => Opcode, payload => Payload}.
