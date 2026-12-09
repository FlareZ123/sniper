#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using W=__uint128_t;
struct Hash { size_t operator()(W x)const{return hash<U>()(U(x)^(U(x>>64)*0x9e3779b97f4a7c15ull));}};
struct P{int a[17]={};int d=-1;};
int p;
int mod(int a){a%=p;return a<0?a+p:a;}
void trim(P&f){while(f.d>=0&&f.a[f.d]==0)--f.d;}
int inv(int a){for(int i=1;i<p;++i)if(a*i%p==1)return i;abort();}
P rem(P f,const P&g){if(g.d<0)abort();int v=inv(g.a[g.d]);for(int i=f.d;i>=g.d;--i){int u=f.a[i]*v%p;if(u)for(int j=0;j<=g.d;++j)f.a[i-g.d+j]=mod(f.a[i-g.d+j]-u*g.a[j]);}f.d=min(f.d,g.d-1);trim(f);return f;}
P gcd(P f,P g){while(g.d>=0){P r=rem(f,g);f=g;g=r;}return f;}
P mul(const P&f,const P&g,const P&h){P r;if(f.d<0||g.d<0)return r;r.d=f.d+g.d;for(int i=0;i<=f.d;++i)for(int j=0;j<=g.d;++j)r.a[i+j]+=f.a[i]*g.a[j];for(int i=0;i<=r.d;++i)r.a[i]=mod(r.a[i]);trim(r);return rem(r,h);}
P powp(P f,const P&h){P r;r.a[0]=1;r.d=0;int b=p;for(;b;b>>=1,f=mul(f,f,h))if(b&1)r=mul(r,f,h);return r;}
bool allowed(const array<int,9>&c){for(int q:{2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97}){p=q;P f;f.d=8;for(int i=0;i<=8;++i)f.a[i]=mod(c[i]);P der;der.d=7;for(int i=1;i<=8;++i)der.a[i-1]=mod(i*f.a[i]);trim(der);if(gcd(f,der).d>0)continue;P z;z.a[1]=1;z.d=1;bool ok=false;for(int k=1;k<=8;++k){z=powp(z,f);if(k!=1&&k!=2&&k!=4&&k!=8)continue;P h=z;h.a[1]=mod(h.a[1]-1);h.d=max(h.d,1);trim(h);int d=gcd(f,h).d;if(d==8){ok=true;break;}if(d!=0) return false;}if(!ok)return false;}return true;}
int main(int argc,char**argv){int n=atoi(argv[1]);set<array<int,9>>seen;int count=0,surv=0;for(int t=2;t<argc;++t){ifstream in(argv[t]);U code;int b;while(in>>code>>b){int d[11]={};for(int i=0;i<=n;++i)in>>d[i];int g=d[1]?1:(d[2]?2:3);if(g>n-8)continue;array<int,9> c={};for(int m=0;m<=(n-g==9?10:0);m+=2){if(n-g==9){if(m==0||d[1]%m)continue;int a[10];for(int i=0;i<10;++i)a[i]=d[i+1];int q[9];q[8]=a[9];for(int i=8;i>=1;--i)q[i-1]=a[i]-m*q[i];if(a[0]!=m*q[0])continue;copy(q,q+9,c.begin());}else for(int i=0;i<=8;++i)c[i]=d[i+g];if(!seen.insert(c).second)continue;++count;if(allowed(c)){++surv;for(int a:c)cout<<a<<" ";cout<<"\n";}}}}cerr<<"distinct "<<count<<" candidates "<<surv<<"\n";}
