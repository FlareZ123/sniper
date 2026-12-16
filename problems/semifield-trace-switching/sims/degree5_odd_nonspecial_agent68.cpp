#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
struct Field{
 int p,n,q; vector<int> mod,neg,inv,square; vector<vector<int>> ad,ml;
 Field(int prime,int power):p(prime),n(power),q(1){for(int i=0;i<n;i++)q*=p;assert(p>=3&&p%2&&q<=256);mod.assign(n+1,0);mod[n]=1;
 if(n>1){bool found=false;for(int z=1;z<q&&!found;z++){int a=z;for(int i=0;i<n;i++){mod[i]=a%p;a/=p;}if(!mod[0])continue;found=true;int lim=1;for(int k=1;k<=n/2&&found;k++){lim*=p;for(int b=0;b<lim&&found;b++){vector<int> g(k+1);g[k]=1;int t=b;for(int i=0;i<k;i++){g[i]=t%p;t/=p;}auto rem=mod;for(int j=n;j>=k;j--){int c=rem[j];for(int i=0;i<=k;i++)rem[i+j-k]=(rem[i+j-k]-c*g[i]+p*p)%p;}bool div=true;for(int j=0;j<k;j++)if(rem[j])div=false;if(div)found=false;}}}assert(found);}else mod[0]=0;
 ad.assign(q,vector<int>(q));ml.assign(q,vector<int>(q));neg.resize(q);inv.resize(q);square.resize(q);vector<vector<int>> digits(q,vector<int>(n));for(int a=0;a<q;a++){int z=a;for(int i=0;i<n;i++){digits[a][i]=z%p;z/=p;}}for(int a=0;a<q;a++)for(int b=0;b<q;b++){int s=0,base=1;for(int i=0;i<n;i++){s+=(digits[a][i]+digits[b][i])%p*base;base*=p;}ad[a][b]=s;if(!s)neg[a]=b;vector<int> c(2*n-1);for(int i=0;i<n;i++)for(int j=0;j<n;j++)c[i+j]=(c[i+j]+digits[a][i]*digits[b][j])%p;for(int j=2*n-2;j>=n;j--)for(int k=0;k<n;k++)c[j-n+k]=(c[j-n+k]-c[j]*mod[k]+p*p)%p;int v=0;for(int i=n-1;i>=0;i--)v=v*p+c[i];ml[a][b]=v;if(v==1)inv[a]=b;}
 for(int a=1;a<q;a++){assert(inv[a]);square[ml[a][a]]=1;}}
 int add(int a,int b)const{return ad[a][b];}int sub(int a,int b)const{return ad[a][neg[b]];}int mul(int a,int b)const{return ml[a][b];}int div(int a,int b)const{assert(b);return ml[a][inv[b]];}int c(int a)const{return ((a%p)+p)%p;}
};
struct Quad{array<int,6> r0,r1;};
struct Census{Field F; vector<Quad> quads; vector<array<int,6>> xp;
 Census(int p,int n):F(p,n){for(int x=1;x<F.q;x++){array<int,6> a;a[0]=1;for(int j=1;j<=5;j++)a[j]=F.mul(a[j-1],x);xp.push_back(a);}for(int a=0;a<F.q;a++)for(int b=1;b<F.q;b++){int disc=F.sub(F.mul(a,a),F.mul(F.c(4),b));if(disc&&!F.square[disc]){Quad u;u.r0[0]=1;u.r1[0]=0;for(int j=1;j<=5;j++){u.r0[j]=F.neg[F.mul(b,u.r1[j-1])];u.r1[j]=F.sub(u.r0[j-1],F.mul(a,u.r1[j-1]));}quads.push_back(u);}}assert(quads.size()==size_t(F.q*(F.q-1)/2));}
 bool irreducible(int s,int b,int c,int d,int e)const{array<int,6> f={F.neg[e],d,F.neg[c],b,F.neg[s],1};auto dot=[&](const array<int,6>&u){int v=u[5];for(int i=0;i<5;i++)v=F.add(v,F.mul(u[i],f[i]));return v;};for(auto &u:xp)if(!dot(u))return false;for(auto &u:quads)if(!dot(u.r1)&&!dot(u.r0))return false;return true;}
 void run(){int q=F.q;ll D=0,C6=0,all=0;auto m=[&](int a,int b){return F.mul(a,b);};auto plus=[&](int a,int b){return F.add(a,b);};auto minus=[&](int a,int b){return F.sub(a,b);};for(int s=0;s<q;s++)if(s!=1)for(int e=1;e<q;e++)if(F.square[e]){int k=F.div(m(minus(1,s),m(plus(1,s),plus(1,s))),F.c(8)),bb=F.div(plus(1,s),F.c(2)),dd=F.inv[m(F.c(2),m(e,minus(1,s)))];for(int d=0;d<q;d++){int cc=plus(k,m(m(minus(d,e),minus(d,e)),dd));for(int b=0;b<q;b++){int c=plus(cc,m(bb,b));all++;if(irreducible(s,b,c,d,e))D++;}}}for(int e=1;e<q;e++)if(F.square[e])for(int b=0;b<q;b++)for(int c=0;c<q;c++)if(irreducible(1,b,c,e,e))C6++;
 int aq=0;for(int x=0;x<q;x++){int y=minus(m(m(x,x),x),x);aq-=y?(F.square[y]?1:-1):0;}ll cm=q%4==1?1LL*aq*aq*aq*aq-4LL*q*aq*aq+2LL*q*q-2:0;ll conjecture=1LL*q*q*q*q-1+cm+2*(F.p==5);cout<<"q="<<q<<" p="<<F.p<<" n="<<F.n<<" D_other="<<D*10<<" C6="<<C6*10<<" a_q="<<aq<<" correction="<<10*(D+C6)-(1LL*q*q*q*q-1)<<" conjecture="<<conjecture<<" total="<<10*(D+C6)<<" status="<<(10*(D+C6)==conjecture?"PASS":"FAIL")<<" candidates="<<all<<"\n";}
};
int main(int argc,char**argv){for(int i=1;i<argc;i++){int q=atoi(argv[i]),p=0,n=0;for(int a=2;a<=q;a++)if(q%a==0){p=a;break;}int k=q;while(k%p==0){k/=p;n++;}assert(k==1&&p>2);Census(p,n).run();}}
