.class public Lme/nillerusr/UpdateService;
.super Landroid/app/Service;
.source "UpdateService.java"


# static fields
.field static service_work:Z = false


# instance fields
.field extras:Landroid/os/Bundle;

.field nm:Landroid/app/NotificationManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private sendNotif()V
    .locals 5

    .line 42
    new-instance v0, Landroid/app/Notification;

    const-string v1, "Update avalible"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const v4, 0x7f020001

    invoke-direct {v0, v4, v1, v2, v3}, Landroid/app/Notification;-><init>(ILjava/lang/CharSequence;J)V

    .line 43
    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Lme/nillerusr/UpdateService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f030004

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object v1, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 45
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lme/nillerusr/UpdateService;->extras:Landroid/os/Bundle;

    const-string v3, "update_url"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v2, 0x0

    .line 46
    invoke-static {p0, v2, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 48
    iput-object v1, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    .line 49
    iget v1, v0, Landroid/app/Notification;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/app/Notification;->flags:I

    .line 50
    iget v1, v0, Landroid/app/Notification;->defaults:I

    or-int/lit8 v1, v1, 0x4

    iput v1, v0, Landroid/app/Notification;->defaults:I

    .line 51
    iget v1, v0, Landroid/app/Notification;->defaults:I

    or-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/app/Notification;->defaults:I

    .line 52
    iget v1, v0, Landroid/app/Notification;->defaults:I

    const/4 v2, 0x1

    or-int/2addr v1, v2

    iput v1, v0, Landroid/app/Notification;->defaults:I

    .line 53
    iget v1, v0, Landroid/app/Notification;->priority:I

    or-int/2addr v1, v2

    iput v1, v0, Landroid/app/Notification;->priority:I

    .line 55
    iget-object v1, p0, Lme/nillerusr/UpdateService;->nm:Landroid/app/NotificationManager;

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 24
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 25
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lme/nillerusr/UpdateService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lme/nillerusr/UpdateService;->nm:Landroid/app/NotificationManager;

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 29
    sget-boolean p2, Lme/nillerusr/UpdateService;->service_work:Z

    if-nez p2, :cond_0

    const/4 p2, 0x1

    .line 31
    sput-boolean p2, Lme/nillerusr/UpdateService;->service_work:Z

    .line 33
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, p0, Lme/nillerusr/UpdateService;->extras:Landroid/os/Bundle;

    .line 34
    invoke-direct {p0}, Lme/nillerusr/UpdateService;->sendNotif()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 p1, 0x2

    return p1
.end method
