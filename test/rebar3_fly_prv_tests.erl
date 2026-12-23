-module(rebar3_fly_prv_tests).

-include_lib("eunit/include/eunit.hrl").

erlang_arg_test() ->
    ?assertEqual(
        [" --build-arg ERLANG_VERSION=", "28.1"],
        rebar3_fly_prv:tool_version_to_arg("  erlang 28.1  ")
    ).

rebar_arg_test() ->
    ?assertEqual(
        [" --build-arg REBAR_VERSION=", "3.28.0"],
        rebar3_fly_prv:tool_version_to_arg("rebar  3.28.0")
    ).

other_tool_test() ->
    ?assertEqual([], rebar3_fly_prv:tool_version_to_arg("elixir 1.19")),
    ?assertEqual([], rebar3_fly_prv:tool_version_to_arg("")).

app_src_test() ->
    Dir = tmp_dir(),
    ok = filelib:ensure_dir(filename:join([Dir, "src", "x"])),
    ok = file:write_file(filename:join([Dir, "src", "my_app.app.src"]), ~""),
    ?assertEqual({ok, my_app}, rebar3_fly_prv:find_app_src(Dir)),
    ok = file:del_dir_r(Dir).

no_app_src_test() ->
    Dir = tmp_dir(),
    ok = filelib:ensure_dir(filename:join([Dir, "src", "x"])),
    ?assertEqual(error, rebar3_fly_prv:find_app_src(Dir)),
    ok = file:del_dir_r(Dir).

tmp_dir() ->
    filename:join(
        filename:basedir(user_cache, "rebar3_fly_tests"),
        integer_to_list(erlang:unique_integer([positive]))
    ).
