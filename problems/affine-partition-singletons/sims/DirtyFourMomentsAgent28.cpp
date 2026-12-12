// Targeted quartic through seventh moment records, exact F17 arithmetic.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using W=uint64_t;using V=vector<int>;using T=array<int,6>;constexpr U ALL=(1u<<17)-1;constexpr W MASK=(1ull<<34)-1;
int m(int x){x%=17;return x<0?x+17:x;}U rot(U u,int a){a=m(a);return ((u<<a)|(u>>(17-a)))&ALL;}int pw[17][16],iv[17],D[6]={1,2,3,4,5,6};int f[17]={};W nodes=0,total=0;unordered_set<W> target[3];int slopes[3]={8,11,4};
W pack(int*c){W z=0;int p=0;for(int i=0;i<17;i++){z|=((1ull<<c[i])-1)<<p;p+=c[i]+1;}return z;}
W canon(W z){W w=z;for(int i=0;i<16;i++){int n=__builtin_ctzll(~z)+1;z=(z>>n)|((z<<(34-n))&MASK);w=min(w,z);}return w;}
int enc(T a,int n){int z=0;for(int i=0;i<n;i++)z=z*17+a[i];return z;}
struct R{W h,k;int a,b,c,d;bool operator<(const R&o)const{return tie(h,k,a,b,c,d)<tie(o.h,o.k,o.a,o.b,o.c,o.d);}};
set<R> H[3];
T moment(int e,int n,int cx=0,int cy=0){T z{};for(int j=0;j<n;j++){int s=0;for(int x=0;x<17;x++)s+=pw[m(f[x]-cy-D[j]*(x-cx))][e];z[j]=m(s);}return z;}
void rec(U xs,U ys,U zs,int moment3){nodes++;if(!xs){total++;if(moment3)return;bool line=true;for(int x=0;x<17;x++)line&=f[x]==m(x*f[1]);if(line)return;
 W hc[3]{};int h[3][17]{};bool hit=false;for(int j=0;j<3;j++){for(int x=0;x<17;x++)h[j][m(f[x]-slopes[j]*x)]++;W k=canon(pack(h[j]));if(target[j].count(k)){hc[j]=k;hit=true;}}if(!hit)return;
 T a=moment(4,3);int aa=enc(a,2);int cx=0,cy=0,idx=4;T b{},c{},d{};
 if(aa){T e=moment(5,3);int j=0,k=1;while(!a[j])j++;while(k==j||!a[k])k++;assert(j<3&&k<3);int u=m(e[j]*iv[m(5*a[j])]),v=m(e[k]*iv[m(5*a[k])]);cx=m((u-v)*iv[m(D[k]-D[j])]);cy=m(u+D[j]*cx);b=moment(5,3,cx,cy);c=moment(6,4,cx,cy);d=moment(7,5,cx,cy);}
 else{b=moment(5,4);if(enc(b,3)){idx=5;T e=moment(6,4);int j=0,k=1;while(!b[j])j++;while(k==j||!b[k])k++;assert(j<4&&k<4);int u=m(e[j]*iv[m(6*b[j])]),v=m(e[k]*iv[m(6*b[k])]);cx=m((u-v)*iv[m(D[k]-D[j])]);cy=m(u+D[j]*cx);c=moment(6,4,cx,cy);d=moment(7,5,cx,cy);}
 else{c=moment(6,4);if(enc(c,4)){idx=6;T e=moment(7,5);c=moment(6,5);int j=0,k=1;while(!c[j])j++;while(k==j||!c[k])k++;assert(j<5&&k<5);int u=m(e[j]*iv[m(7*c[j])]),v=m(e[k]*iv[m(7*c[k])]);cx=m((u-v)*iv[m(D[k]-D[j])]);cy=m(u+D[j]*cx);d=moment(7,5,cx,cy);}
 else{idx=8;d=moment(8,6);assert(!enc(moment(7,5),5));}}}
 for(int j=0;j<3;j++)if(hc[j]){int k[17];int delta=m(cy-slopes[j]*cx);for(int i=0;i<17;i++)k[i]=h[j][m(i+delta)];H[j].insert({hc[j],pack(k),aa,enc(b,3),enc(c,4),enc(d,idx==8?6:5)});}return;}
 int best=18,x=-1;U opts=0;for(U u=xs;u;u&=u-1){int i=__builtin_ctz(u);U c=ys&rot(zs,-i);int n=__builtin_popcount(c);if(n<best){best=n;x=i;opts=c;if(n<=1)break;}}if(!best)return;xs^=1u<<x;for(U u=opts;u;u&=u-1){int y=__builtin_ctz(u);f[x]=y;rec(xs,ys^(1u<<y),zs^(1u<<m(x+y)),m(moment3+pw[x][2]*y));}}
int main(int argc,char**argv){for(int a=0;a<17;a++){pw[a][0]=1;for(int i=1;i<16;i++)pw[a][i]=m(pw[a][i-1]*a);for(int b=1;b<17;b++)if(m(a*b)==1)iv[a]=b;}for(int j=0;j<3;j++){ifstream in("fourtargets-"+to_string(j)+".txt");W z;while(in>>z)target[j].insert(z);assert(!target[j].empty());}int lo=atoi(argv[1]),hi=atoi(argv[2]);for(int a=lo;a<hi;a++)if(a!=16){f[1]=a;rec(ALL^3u,ALL^1u^(1u<<a),ALL^1u^(1u<<m(1+a)),a);cout<<"a "<<a<<" nodes "<<nodes<<" total "<<total;for(auto&h:H)cout<<" "<<h.size();cout<<endl;}for(int j=0;j<3;j++){ofstream f("fourmom-"+to_string(lo)+"-"+to_string(hi)+"-"+to_string(j)+".txt");for(auto z:H[j])f<<z.h<<" "<<z.k<<" "<<z.a<<" "<<z.b<<" "<<z.c<<" "<<z.d<<"\n";}}
