.class public Lcom/valvesoftware/ValveActivity2;
.super Ljava/lang/Object;
.source "ValveActivity2.java"


# static fields
.field public static mPref:Landroid/content/SharedPreferences;

.field private static mSingleton:Landroid/app/Activity;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findGameinfo(Ljava/lang/String;)Z
    .locals 8

    .line 32
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 33
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 36
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 38
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 40
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 42
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "gameinfo.txt"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public static initNatives(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 10

    .line 81
    const-string v0, "mod"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/valvesoftware/ValveActivity2;->mPref:Landroid/content/SharedPreferences;

    .line 82
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 83
    sget-object v2, Lcom/valvesoftware/ValveActivity2;->mPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lme/nillerusr/LauncherActivity;->getDefaultDir()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/srceng"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "gamepath"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 85
    const-string v3, "argv"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 86
    const-string v5, "gamedir"

    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 87
    const-string v6, "gamelibdir"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 88
    const-string v7, "vpk"

    invoke-virtual {p1, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 89
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "argv="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "SRCAPK"

    invoke-static {v9, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v5, :cond_0

    .line 91
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 92
    :cond_0
    const-string v5, "portal2"

    :cond_1
    if-eqz v4, :cond_2

    .line 94
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 95
    :cond_2
    sget-object v4, Lcom/valvesoftware/ValveActivity2;->mPref:Landroid/content/SharedPreferences;

    const-string v7, "-console"

    invoke-interface {v4, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 97
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "-game "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v6, :cond_4

    .line 99
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    .line 100
    const-string v5, "APP_MOD_LIB"

    invoke-static {v5, v6, v4}, Lcom/valvesoftware/ValveActivity2;->setenv(Ljava/lang/String;Ljava/lang/String;I)I

    .line 102
    :cond_4
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {p0, v5}, Lme/nillerusr/ExtractAssets;->extractVPK(Landroid/content/Context;Ljava/lang/Boolean;)V

    .line 104
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/extras_dir.vpk"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_5

    .line 105
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    .line 106
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 108
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v5, "vpks="

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    const-string p1, "EXTRAS_VPK_PATH"

    invoke-static {p1, p0, v4}, Lcom/valvesoftware/ValveActivity2;->setenv(Ljava/lang/String;Ljava/lang/String;I)I

    .line 111
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LANG"

    invoke-static {p1, p0, v4}, Lcom/valvesoftware/ValveActivity2;->setenv(Ljava/lang/String;Ljava/lang/String;I)I

    .line 112
    const-string p0, "APP_DATA_PATH"

    iget-object p1, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-static {p0, p1, v4}, Lcom/valvesoftware/ValveActivity2;->setenv(Ljava/lang/String;Ljava/lang/String;I)I

    .line 113
    const-string p0, "APP_LIB_PATH"

    iget-object p1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-static {p0, p1, v4}, Lcom/valvesoftware/ValveActivity2;->setenv(Ljava/lang/String;Ljava/lang/String;I)I

    .line 115
    sget-object p0, Lcom/valvesoftware/ValveActivity2;->mPref:Landroid/content/SharedPreferences;

    const-string p1, "rodir"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    const-string p1, "VALVE_GAME_PATH"

    if-eqz p0, :cond_6

    .line 116
    invoke-static {}, Lme/nillerusr/LauncherActivity;->getAndroidDataDir()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v4}, Lcom/valvesoftware/ValveActivity2;->setenv(Ljava/lang/String;Ljava/lang/String;I)I

    goto :goto_0

    .line 118
    :cond_6
    invoke-static {p1, v2, v4}, Lcom/valvesoftware/ValveActivity2;->setenv(Ljava/lang/String;Ljava/lang/String;I)I

    .line 120
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v9, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    # gb7: CRITICAL FIX for gb6's launch crash. gb6's scissor edit accidentally
    # consumed the 'new-instance p0, Ljava/lang/StringBuilder;' that used to sit
    # after :cond_ghostrec. The dex then called StringBuilder;-><init> on p0 while
    # it held a String - invalid dex. ART's verifier rejected initNatives at class
    # load => VerifyError => "Game crashed" on launch. jadx flagged it (ERROR
    # count 1) and it was wrongly dismissed as a decompiler quirk. gb7 restores
    # the new-instance after :cond_scissor; new verification gates added to the
    # build script so this class of bug can never ship again:
    #   (1) check_dex_invariants.py - invoke-direct <init> in non-ctor methods
    #       must be preceded by new-instance of the same type in the same BB.
    #   (2) jadx must complete with zero errors.
    # The +r_portalscissor 0 argv is unchanged from gb6 - it never actually ran
    # on device (gb6 crashed before it could).
    # gb6 = gb5 + r_portalscissor 0. Same safe 'un-cull' class as gb5's levers - no
    # render-path switch, so it cannot crash like gb4's fastpath 0 did.
    # r_portalscissor ships at 1 in this port (upstream ASW default is 0). It gates a
    # SetScissorRect() around portal-view draws INSIDE the fastpath we keep ON
    # (DrawPortalsUsingStencils, PortalRender.cpp ~line 1159). If the clip-space ->
    # viewport rect math is off on the mobile aspect ratio, everything drawn in the
    # portal view - including the player ghost model - is scissored to a wrong rect
    # and never reaches the screen. Disabling costs only a little fill.
    # Player-side gates (m_bReadyToDraw / ShouldDraw / Util_PIP_ShouldDrawPlayer) have
    # no cvar levers left - scissor was the last one. If a model is still invisible
    # after gb6, the fix is native (ghost-creation distance gate in
    # C_Prop_Portal::BuildPortalGhostRenderInfo) - see the NativePort repo.
    #
    # gb5: revert gb4's crash (r_portal_fastpath 0 forced the legacy DrawPortalsUsingStencils_Old
    # path, which this GLES port never exercises => crash). fastpath stays at its default 1.
    # Model fix now uses ONLY safe levers that stop portal-view culling of the player/ghost draws.
    # Each token only injected if the user's own argv doesn't already mention the name.
    #
    # --- touch buttons (unchanged) ---
    # touch_removebutton noclip : wall-clip button removed
    # touch_setcommand tduck +duck : toggle-crouch -> HOLD crouch
    #
    # --- fps counter (gb3's cl_showfps 1 was barely visible; gb2's netgraph readout was proven readable) ---
    # net_graph 1 : Source's inbuilt readout (fps/ping/loss/choke + graph)
    # net_graphproportionalfont 1 : larger proportional font (gb2 had the tiny fixed one)
    # net_graphpos 1 : right side of screen
    # cl_showfps 0 : tiny single-line counter off
    #
    # --- character/other models invisible through portals: SAFE levers only ---
    # r_PortalTestEnts 0 : stops clipping entities against portal frustums in
    #   CClientLeafSystem::ExtractCulledRenderables (RELEASE-flagged cvar, default 1) - the
    #   main culler that can discard player/ghost draws in portal views
    # r_portal_use_pvs_optimization 0 : stops culling portal views when portal is outside PVS
    # r_portal_use_complex_frustums 0 : upstream help: "View optimization, turn this off if you
    #   get odd visual bugs" - fixes view-clip bugs (also the lever I suggested testing for gb4)
    # r_portal_fastpath_max_ghost_recursion 4 (from 2) : deeper nested ghost draws through
    #   portal-in-portal views
    # r_portalscissor 0 (gb6) : portal-view scissor rect off - last safe cvar lever for the
    #   blank-portal-view symptom on mobile aspect ratios
    # portal_ghosts_disable 0 + r_shadows 1 + r_shadowmaxrendered 32 + r_shadowfromworldlights 1
    #   (kept from gb3)
    #
    # --- perf (unchanged from gb3) ---
    # fps_max 60 + fps_max_menu 60 + r_dynamic 0 + snd_mixahead 0.05 + engine_no_focus_sleep 0
    const-string p0, "touch_removebutton"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_touchnoclip

    const-string p0, " +touch_removebutton noclip"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_touchnoclip
    const-string p0, "touch_setcommand"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_touchtduck

    const-string p0, " +touch_setcommand tduck +duck"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_touchtduck
    const-string p0, "cl_showfps"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_showfps

    const-string p0, " +cl_showfps 0"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_showfps
    const-string p0, "net_graph"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_netgraph

    const-string p0, " +net_graph 1 +net_graphproportionalfont 1 +net_graphpos 1"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_netgraph
    const-string p0, "fps_max"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_fpsmax

    const-string p0, " +fps_max 60 +fps_max_menu 60"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_fpsmax
    const-string p0, "r_dynamic"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_rdyn

    const-string p0, " +r_dynamic 0"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_rdyn
    const-string p0, "portal_ghosts_disable"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_ghosts

    const-string p0, " +portal_ghosts_disable 0 +r_shadows 1 +r_shadowmaxrendered 32 +r_shadowfromworldlights 1"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_ghosts
    const-string p0, "snd_mixahead"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_mixahead

    const-string p0, " +snd_mixahead 0.05"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_mixahead
    const-string p0, "engine_no_focus_sleep"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_nofocus

    const-string p0, " +engine_no_focus_sleep 0"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_nofocus
    const-string p0, "r_PortalTestEnts"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_portaltest

    const-string p0, " +r_PortalTestEnts 0"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_portaltest
    const-string p0, "r_portal_use_pvs_optimization"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_pvsopt

    const-string p0, " +r_portal_use_pvs_optimization 0"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_pvsopt
    const-string p0, "r_portal_use_complex_frustums"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_cplxfrust

    const-string p0, " +r_portal_use_complex_frustums 0"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_cplxfrust
    const-string p0, "r_portal_fastpath_max_ghost_recursion"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_ghostrec

    const-string p0, " +r_portal_fastpath_max_ghost_recursion 4"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_ghostrec
    const-string p0, "r_portalscissor"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_scissor

    const-string p0, " +r_portalscissor 0"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_scissor
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "argv="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v9, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    invoke-static {v3}, Lcom/valvesoftware/ValveActivity2;->setArgs(Ljava/lang/String;)V

    return-void
.end method

.method public static isModGameinfoExists(Ljava/lang/String;)Z
    .locals 5

    .line 53
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 57
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p0, v2

    .line 59
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "gameinfo.txt"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private static native nativeOnActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V
.end method

.method public static preInit(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 3

    .line 68
    const-string v0, "mod"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/valvesoftware/ValveActivity2;->mPref:Landroid/content/SharedPreferences;

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lme/nillerusr/LauncherActivity;->getDefaultDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/srceng"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "gamepath"

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 70
    const-string v0, "gamedir"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 71
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    :cond_0
    const-string p1, "portal2"

    .line 74
    :cond_1
    invoke-static {p0}, Lcom/valvesoftware/ValveActivity2;->findGameinfo(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/valvesoftware/ValveActivity2;->isModGameinfoExists(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public static native setArgs(Ljava/lang/String;)V
.end method

.method public static native setenv(Ljava/lang/String;Ljava/lang/String;I)I
.end method
