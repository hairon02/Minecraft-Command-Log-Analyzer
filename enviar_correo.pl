#!/usr/bin/perl
use strict;
use warnings;
use Net::SMTP::SSL;

my ($to, $subject, $file) = @ARGV;

open(my $fh, '<', $file) or die "No se pudo abrir el reporte";
my $body = do { local $/; <$fh> };
close $fh;

my $smtp = Net::SMTP::SSL->new(
    'smtp.gmail.com',
    Port    => 465,
    Timeout => 60,
    Debug   => 0,
) or die "No se pudo conectar a Gmail SMTP";

$smtp->auth(
    'example@gmail.com',
    'example'
) or die "Fallo de autenticación";

$smtp->mail('example@gmail.com');
$smtp->to($to);
$smtp->data();
$smtp->datasend("To: $to\n");
$smtp->datasend('From: Minecraft Monitor <example@gmail.com>\n');
$smtp->datasend("Subject: $subject\n\n");
$smtp->datasend($body);
$smtp->dataend();
$smtp->quit;
