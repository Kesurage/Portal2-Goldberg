.class Lme/nillerusr/DirchActivity$3;
.super Ljava/lang/Object;
.source "DirchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/nillerusr/DirchActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/nillerusr/DirchActivity;


# direct methods
.method constructor <init>(Lme/nillerusr/DirchActivity;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lme/nillerusr/DirchActivity$3;->this$0:Lme/nillerusr/DirchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 146
    sget-object p1, Lme/nillerusr/DirchActivity;->cur_dir:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 147
    sget-object p1, Lme/nillerusr/LauncherActivity;->GamePath:Landroid/widget/EditText;

    const-string v0, "/"

    if-eqz p1, :cond_0

    .line 148
    sget-object p1, Lme/nillerusr/LauncherActivity;->GamePath:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lme/nillerusr/DirchActivity;->cur_dir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :cond_0
    iget-object p1, p0, Lme/nillerusr/DirchActivity$3;->this$0:Lme/nillerusr/DirchActivity;

    iget-object p1, p1, Lme/nillerusr/DirchActivity;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lme/nillerusr/DirchActivity;->cur_dir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gamepath"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 151
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 152
    iget-object p1, p0, Lme/nillerusr/DirchActivity$3;->this$0:Lme/nillerusr/DirchActivity;

    invoke-virtual {p1}, Lme/nillerusr/DirchActivity;->finish()V

    :cond_1
    return-void
.end method
