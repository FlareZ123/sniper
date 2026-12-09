#pragma once
#define main prior_main
#include "exclusive_m4_scalar_window_agent31.cpp"
#undef main
#include <bits/stdc++.h>
const string abc="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
P parse(string s){assert(s.size()==5);P p{};for(int i=0;i<5;i++){auto k=abc.find(s.at(i));assert(k!=string::npos);p[i]=k;}return p;}
bool rank3(P p){using R=array<int,4>;R u{},v{};int r=0;for(int a=-5;a<=5;a++)for(int b=-5;b<=5;b++)for(int c=-5;c<=5;c++)for(int d=-5;d<=5;d++){R w{a,b,c,d};if(!(a||b||c||d)||max(0,-a-b-c-d)+max(0,a)+max(0,b)+max(0,c)+max(0,d)>5||a*p[1]+b*p[2]+c*p[3]+d*p[4])continue;if(!r){u=w;r=1;continue;}if(r==1){bool independent=false;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(u[i]*w[j]!=u[j]*w[i])independent=true;if(independent)v=w,r=2;continue;}for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(u[i]*(v[j]*w[k]-v[k]*w[j])-u[j]*(v[i]*w[k]-v[k]*w[i])+u[k]*(v[i]*w[j]-v[j]*w[i]))return true;}return false;}
void checkpal(P p){assert(p[0]==0&&p[4]<=40&&is_sorted(p.begin(),p.end())&&set<ll>(p.begin(),p.end()).size()==5&&gcd(gcd(p[1],p[2]),gcd(p[3],p[4]))==1);P q={0,p[4]-p[3],p[4]-p[2],p[4]-p[1],p[4]};assert(p<=q&&shortrel(p)&&rank3(p));int at;size_t last;assert(!dead(p,6,word6,at,last));W=4;}
vector<int> initial_prefix(Automaton&a){int at;auto S=runword(a,a.initial(),longword(),at);S=runword(a,move(S),word4,at);assert(!S.empty());return S;}
int reversed(Automaton&a,int s){auto&q=a.pos[s];ull w=0;for(int j=0;j<4;j++){int k=3-j;if(j)w=25*w+5*a.color(q[4+k+1]-q[k])+a.color(q[4+k]-q[k]);else w=a.color(q[4+k]-q[k]);}return a.lookup(w);}
vector<int> readword(istream&f){int n;assert(bool(f>>n)&&n>=0);vector<int>w(n);for(int&x:w)assert(bool(f>>x)&&x>=0);return w;}
set<string> readexcluded(string path){ifstream f(path);assert(f);set<string> seen;string s;while(f>>s){assert(s.size()==5&&seen.insert(s).second);}return seen;}
