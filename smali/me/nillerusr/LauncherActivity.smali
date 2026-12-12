.class public Lme/nillerusr/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"


# static fields
.field static EnvEdit:Landroid/widget/EditText; = null

.field static GamePath:Landroid/widget/EditText; = null

.field public static PKG_NAME:Ljava/lang/String; = null

.field static final REQUEST_PERMISSIONS:I = 0x2a

.field public static can_write:Z = true

.field static check_updates:Landroid/widget/CheckBox;

.field static cmdArgs:Landroid/widget/EditText;

.field static res_height:Landroid/widget/EditText;

.field static res_width:Landroid/widget/EditText;

.field public static final sdk:I

.field static useVolumeButtons:Landroid/widget/CheckBox;


# instance fields
.field public mPref:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lme/nillerusr/LauncherActivity;->sdk:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static changeButtonsStyle(Landroid/view/ViewGroup;)V
    .locals 7

    .line 94
    sget v0, Lme/nillerusr/LauncherActivity;->sdk:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    goto :goto_2

    .line 97
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_6

    .line 101
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 106
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 108
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2}, Lme/nillerusr/LauncherActivity;->changeButtonsStyle(Landroid/view/ViewGroup;)V

    goto :goto_1

    .line 111
    :cond_2
    instance-of v3, v2, Landroid/widget/Button;

    const/high16 v4, 0x41700000    # 15.0f

    const/4 v5, -0x1

    if-eqz v3, :cond_4

    .line 113
    check-cast v2, Landroid/widget/Button;

    .line 114
    invoke-virtual {v2}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_3

    const/16 v6, 0x60

    .line 115
    invoke-virtual {v3, v6}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 116
    :cond_3
    invoke-virtual {v2, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 117
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 119
    invoke-virtual {v2}, Landroid/widget/Button;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_1

    .line 121
    :cond_4
    instance-of v3, v2, Landroid/widget/EditText;

    if-eqz v3, :cond_5

    .line 123
    check-cast v2, Landroid/widget/EditText;

    const v3, -0xd8d8d9

    .line 124
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 125
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 126
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextSize(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_6
    :goto_2
    return-void
.end method

.method public static getAndroidDataDir()Ljava/lang/String;
    .locals 3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lme/nillerusr/LauncherActivity;->getDefaultDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Android/data/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lme/nillerusr/LauncherActivity;->PKG_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/files"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 86
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 87
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 88
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method public static getDefaultDir()Ljava/lang/String;
    .locals 2

    .line 78
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 79
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 80
    :cond_1
    :goto_0
    const-string v0, "/sdcard/"

    return-object v0
.end method


# virtual methods
.method public applyPermissions([Ljava/lang/String;I)V
    .locals 4

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 55
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_1

    .line 56
    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Lme/nillerusr/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    .line 57
    aget-object v3, p1, v2

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 60
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 61
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 62
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 63
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 64
    :cond_2
    invoke-virtual {p0, p1, p2}, Lme/nillerusr/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_3
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 137
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 138
    invoke-virtual {p0}, Lme/nillerusr/LauncherActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lme/nillerusr/LauncherActivity;->PKG_NAME:Ljava/lang/String;

    const/4 p1, 0x1

    .line 139
    invoke-virtual {p0, p1}, Lme/nillerusr/LauncherActivity;->requestWindowFeature(I)Z

    .line 141
    sget v0, Lme/nillerusr/LauncherActivity;->sdk:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const v1, 0x1030224

    .line 142
    invoke-super {p0, v1}, Landroid/app/Activity;->setTheme(I)V

    goto :goto_0

    :cond_0
    const v1, 0x1030005

    .line 144
    invoke-super {p0, v1}, Landroid/app/Activity;->setTheme(I)V

    .line 146
    :goto_0
    const-string v1, "mod"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lme/nillerusr/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lme/nillerusr/LauncherActivity;->mPref:Landroid/content/SharedPreferences;

    const v1, 0x7f030001

    .line 148
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->setContentView(I)V

    const v1, 0x7f06000b

    .line 150
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const v1, 0x7f06000c

    .line 152
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    sput-object v1, Lme/nillerusr/LauncherActivity;->cmdArgs:Landroid/widget/EditText;

    const v1, 0x7f06000d

    .line 153
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    sput-object v1, Lme/nillerusr/LauncherActivity;->EnvEdit:Landroid/widget/EditText;

    const v1, 0x7f06000e

    .line 154
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    sput-object v1, Lme/nillerusr/LauncherActivity;->GamePath:Landroid/widget/EditText;

    const v1, 0x7f060009

    .line 168
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 169
    new-instance v3, Lme/nillerusr/LauncherActivity$1;

    invoke-direct {v3, p0}, Lme/nillerusr/LauncherActivity$1;-><init>(Lme/nillerusr/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060008

    .line 175
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 176
    new-instance v3, Lme/nillerusr/LauncherActivity$2;

    invoke-direct {v3, p0}, Lme/nillerusr/LauncherActivity$2;-><init>(Lme/nillerusr/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f06000f

    .line 194
    invoke-virtual {p0, v1}, Lme/nillerusr/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 195
    new-instance v3, Lme/nillerusr/LauncherActivity$3;

    invoke-direct {v3, p0}, Lme/nillerusr/LauncherActivity$3;-><init>(Lme/nillerusr/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    invoke-virtual {p0}, Lme/nillerusr/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/high16 v3, 0x7f040000

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 210
    sget-object v1, Lme/nillerusr/LauncherActivity;->cmdArgs:Landroid/widget/EditText;

    iget-object v3, p0, Lme/nillerusr/LauncherActivity;->mPref:Landroid/content/SharedPreferences;

    const-string v4, "argv"

    const-string v5, "-console"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 211
    sget-object v1, Lme/nillerusr/LauncherActivity;->GamePath:Landroid/widget/EditText;

    iget-object v3, p0, Lme/nillerusr/LauncherActivity;->mPref:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lme/nillerusr/LauncherActivity;->getDefaultDir()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/srceng"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "gamepath"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 212
    sget-object v1, Lme/nillerusr/LauncherActivity;->EnvEdit:Landroid/widget/EditText;

    iget-object v3, p0, Lme/nillerusr/LauncherActivity;->mPref:Landroid/content/SharedPreferences;

    const-string v4, "env"

    const-string v5, "LIBGL_USEVBO=0"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 217
    invoke-virtual {p0}, Lme/nillerusr/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Lme/nillerusr/LauncherActivity;->changeButtonsStyle(Landroid/view/ViewGroup;)V

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const/4 v0, 0x2

    .line 221
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v1, v0, v2

    const-string v1, "android.permission.RECORD_AUDIO"

    aput-object v1, v0, p1

    const/16 p1, 0x2a

    invoke-virtual {p0, v0, p1}, Lme/nillerusr/LauncherActivity;->applyPermissions([Ljava/lang/String;I)V

    :cond_1
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 300
    const-string v0, "SRCAPK"

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    iget-object v0, p0, Lme/nillerusr/LauncherActivity;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p0, v0}, Lme/nillerusr/LauncherActivity;->saveSettings(Landroid/content/SharedPreferences$Editor;)V

    .line 302
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    const/16 p2, 0x2a

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    .line 70
    aget p1, p3, p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    const p1, 0x7f04000b

    const/4 p2, 0x1

    .line 71
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 72
    invoke-virtual {p0}, Lme/nillerusr/LauncherActivity;->finish()V

    :cond_0
    return-void
.end method

.method public saveSettings(Landroid/content/SharedPreferences$Editor;)V
    .locals 4

    .line 234
    sget-object v0, Lme/nillerusr/LauncherActivity;->cmdArgs:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 235
    sget-object v1, Lme/nillerusr/LauncherActivity;->GamePath:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 236
    sget-object v2, Lme/nillerusr/LauncherActivity;->EnvEdit:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 238
    const-string v3, "argv"

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 239
    const-string v0, "gamepath"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 240
    const-string v0, "env"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 243
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public startSource(Landroid/view/View;)V
    .locals 3

    .line 248
    sget-object p1, Lme/nillerusr/LauncherActivity;->GamePath:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 250
    iget-object p1, p0, Lme/nillerusr/LauncherActivity;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 251
    invoke-virtual {p0, p1}, Lme/nillerusr/LauncherActivity;->saveSettings(Landroid/content/SharedPreferences$Editor;)V

    .line 256
    sget v0, Lme/nillerusr/LauncherActivity;->sdk:I

    const/16 v1, 0x13

    const-string v2, "immersive_mode"

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    .line 257
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 259
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 261
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 263
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lorg/libsdl/app/SDLActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x10000000

    .line 264
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 265
    invoke-virtual {p0, p1}, Lme/nillerusr/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
