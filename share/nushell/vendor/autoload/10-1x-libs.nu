do --env {
    const share_path = path self ....
    $env.NU_LIB_DIRS = if ($env.NU_LIB_DIRS | describe) == string {
        $env.NU_LIB_DIRS | split row :
    } else {
        $env.NU_LIB_DIRS
    }
    | append ( $share_path | path join 1x/nu )
    | uniq | str join :
}
