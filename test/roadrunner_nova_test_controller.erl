-module(roadrunner_nova_test_controller).
-moduledoc false.

-export([unreachable/1, uploaded/1, decoded/1]).

%% The plugins stop the pipeline before the controller.
unreachable(_Req) ->
    {status, 500}.

uploaded(#{params := Params, files := Files}) ->
    {json, #{params => Params, files => length(Files)}}.

decoded(#{json := Json}) ->
    {json, Json}.
