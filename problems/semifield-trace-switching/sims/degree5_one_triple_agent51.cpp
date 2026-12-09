// Degree-five one-triple exact count using Agent37's pencil bijection.
// Independent base-field implementation with an exhaustive irreducibility table.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using u64=uint64_t;
int ipow(int a,int b){int x=1;while(b--)x*=a;return x;}
vector<int> digits(int a,int q,int n){vector<int> v(n);for(int&i:v){i=a%q;a/=q;}return v;}
int enc(const vector<int>&v,int q){int a=0;for(int i=(int)v.size()-1;i>=0;i--)a=a*q+v[i];return a;}
vector<int> rempoly(vector<int>a,const vector<int>&b,const vector<vector<int>>&add,const vector<vector<int>>&mul,const vector<int>&neg){while(!a.empty()&&!a.back())a.pop_back();while(a.size()>=b.size()){int k=(int)a.size()-(int)b.size(),c=a.back();for(int j=0;j<(int)b.size();j++)a[j+k]=add[a[j+k]][neg[mul[c][b[j]]]];while(!a.empty()&&!a.back())a.pop_back();}return a;}
struct Base {
 int q,p,r; vector<int> mod,inv,neg; vector<vector<int>> A,M;
 Base(int q):q(q){p=2;while(q%p)p++;r=0;int t=q;while(t%p==0)t/=p,r++;assert(t==1);for(int d=2;d*d<=p;d++)assert(p%d);
  vector<vector<int>> a(p,vector<int>(p)),m=a;vector<int> n(p);for(int i=0;i<p;i++){n[i]=(p-i)%p;for(int j=0;j<p;j++)a[i][j]=(i+j)%p,m[i][j]=i*j%p;}
  for(int k=1;k<q;k++){auto f=digits(k,p,r);f.push_back(1);if(!f[0])continue;bool ok=1;for(int d=1;d<=r/2&&ok;d++)for(int j=0;j<ipow(p,d);j++){auto g=digits(j,p,d);g.push_back(1);if(rempoly(f,g,a,m,n).empty()){ok=0;break;}}if(ok){mod=f;break;}}assert(!mod.empty());
  A.assign(q,vector<int>(q));M=A;neg.resize(q);inv.resize(q);
  for(int i=0;i<q;i++)for(int j=0;j<q;j++){auto u=digits(i,p,r),v=digits(j,p,r);vector<int>w(r);for(int k=0;k<r;k++)w[k]=(u[k]+v[k])%p;A[i][j]=enc(w,p);vector<int>x(2*r-1);for(int k=0;k<r;k++)for(int l=0;l<r;l++)x[k+l]=(x[k+l]+u[k]*v[l])%p;for(int k=2*r-2;k>=r;k--)for(int l=0;l<r;l++)x[k-r+l]=(x[k-r+l]+p-x[k]*mod[l]%p)%p;x.resize(r);M[i][j]=enc(x,p);if(!A[i][j])neg[i]=j;if(M[i][j]==1)inv[i]=j;}
 }
 int sub(int a,int b)const{return A[a][neg[b]];}
};
using V=array<int,6>;
struct Cnt{Base B;int q,Q;vector<uint8_t> good;vector<array<int,3>> gs;Cnt(int q):B(q),q(q),Q(ipow(q,5)),good(Q,1){}
 int index(const V&x)const{int k=0;for(int i=4;i>=0;i--)k=k*q+x[i];return k;}
 V mul(V a,V b,int da,int db)const{V c{};for(int i=0;i<=da;i++)for(int j=0;j<=db;j++)c[i+j]=B.A[c[i+j]][B.M[a[i]][b[j]]];return c;}
 V add(V a,const V&b,int c=1)const{for(int i=0;i<6;i++)a[i]=B.A[a[i]][B.M[c][b[i]]];return a;}
 V scale(V a,int c)const{for(int&i:a)i=B.M[i][c];return a;}
 V form(int k,int d)const{V a{};a[d]=1;for(int i=0;i<d;i++)a[i]=k%q,k/=q;return a;}
 void table(){for(int a=0;a<q;a++){V f{B.neg[a],1};for(int k=0;k<ipow(q,4);k++)good[index(mul(f,form(k,4),1,4))]=0;}for(int a=0;a<q;a++)for(int b=0;b<q;b++){bool irr=true;for(int x=0;x<q;x++)if(!B.A[B.A[B.M[x][x]][B.M[a][x]]][b]){irr=false;break;}if(!irr)continue;V f{b,a,1};for(int k=0;k<ipow(q,3);k++)good[index(mul(f,form(k,3),2,3))]=0;}u64 n=0;for(int t:good)n+=t;assert(n==(u64)(Q-q)/5);}
 void run(){auto begin=chrono::steady_clock::now();table();for(int a=0;a<q;a++)if(a!=0&&a!=1)for(int b=a+1;b<q;b++)if(b!=1)for(int c=b+1;c<q;c++)if(c!=1){int s1=B.neg[B.A[B.A[a][b]][c]],s2=B.A[B.A[B.M[a][b]][B.M[a][c]]][B.M[b][c]],s3=B.neg[B.M[B.M[a][b]][c]];gs.push_back({s1,s2,s3});}assert(gs.size()==(u64)(q-2)*(q-3)*(q-4)/6);u64 pass=0,cps=0;V D{0,B.neg[1],1};
 for(int c0=1;c0<q;c0++)for(int c1=0;c1<q;c1++)if(c1!=1&&B.A[c0][c1]){cps++;V C{0,c1,c0},E{B.sub(c1,1),B.A[c0][1]};int norm=B.inv[B.neg[B.M[c0][c0]]];V CC=scale(mul(C,C,2,2),norm),CE=scale(mul(C,E,2,2),norm),EE=scale(mul(E,E,2,2),norm);V DC=scale(mul(D,C,2,2),norm),DE=scale(mul(D,E,2,2),norm);V initial{};for(int i=0;i<5;i++)initial[i+1]=B.neg[CC[i]];assert(initial[5]==1);vector<array<int,5>> shifts;for(int h=0;h<q;h++)for(int k=0;k<q;k++){auto f=add(scale(DC,h),DE,k);array<int,5>a{};copy(f.begin(),f.begin()+5,a.begin());shifts.push_back(a);}
 for(auto g:gs){V f=add(add(add(initial,CC,B.neg[g[0]]),CE,B.neg[g[1]]),EE,B.neg[g[2]]);assert(f[5]==1);for(auto&s:shifts){int idx=0;for(int i=4;i>=0;i--)idx=idx*q+B.A[f[i]][s[i]];pass+=good[idx];}}
 }
 assert(cps==(u64)q*q-3*q+3);assert((pass*5)%6==0);cout<<"q="<<q<<" pencils="<<cps<<" split_cubics="<<gs.size()<<" irreducible_tests_pass="<<pass<<" T1="<<pass*5/6<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
};
int main(int argc,char**argv){for(int i=1;i<argc;i++)Cnt(stoi(argv[i])).run();}
