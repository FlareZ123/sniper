#include <bits/stdc++.h>
using namespace std; using U=uint64_t;using W=__uint128_t; vector<int>spf;
U mulmod(U a,U b,U m){return (W)a*b%m;}
U powmod(U a,U e,U m){U r=1;for(;e;e>>=1,a=mulmod(a,a,m))if(e&1)r=mulmod(r,a,m);return r;}
int leg(U a,U p){U x=powmod(a%p,(p-1)/2,p);return x==1?1:x==p-1?-1:0;}
U sqrtmod(U a,U p){if(p%4==3)return powmod(a,(p+1)/4,p);U q=p-1,s=__builtin_ctzll(q);q>>=s;U z=2;while(leg(z,p)!=-1)++z;U c=powmod(z,q,p),t=powmod(a,q,p),r=powmod(a,(q+1)/2,p),m=s;while(t!=1){U i=1,b=mulmod(t,t,p);while(b!=1){b=mulmod(b,b,p);++i;}if(i>=m)abort();b=powmod(c,1ULL<<(m-i-1),p);r=mulmod(r,b,p);c=mulmod(b,b,p);t=mulmod(t,c,p);m=i;}return r;}
U T(U n,U x,U p){U a=1,b=x;if(!n)return a;for(int i=63-__builtin_clzll(n);i>=0;i--){U d=(2*mulmod(a,b,p)+p-x)%p;if(n>>i&1){a=d;b=(2*mulmod(b,b,p)+p-1)%p;}else{a=(2*mulmod(a,a,p)+p-1)%p;b=d;}}return a;}
vector<pair<U,U>> primepowers(U m){vector<pair<U,U>>f;while(m>1){U p=spf[m],v=1;do{m/=p;v*=p;}while(m%p==0);f.push_back({p,v});}return f;}
U order(U x,U p,U d){if(T(d,x,p)!=1)abort();for(auto [q,v]:primepowers(d))while(d%q==0&&T(d/q,x,p)==1)d/=q;return d;}
vector<U> roots(U d,int sig){vector<U> r{0};U M=1;for(auto [q,v]:primepowers(d)){vector<U>a;if(q==2){if(sig==1){a={1};if(v>=4)a.push_back(v-1);if(v>=8){a.push_back(v/2+1);a.push_back(v/2-1);}}else if(v==2)a={1};}else if(sig==1)a={1,v-1};else if(q%4==1){U z=sqrtmod(q-1,q),qq=q;while(qq<v){U mod=qq*q;U t=((mulmod(z,z,mod)+1)%mod)/qq;U k=mulmod((q-t)%q,powmod((2*z)%q,q-2,q),q);z+=k*qq;qq=mod;}if(mulmod(z,z,v)!=v-1)abort();a={z,v-z};}
 if(a.empty())return {};U phi=v-v/q,inv=powmod(M%v,phi-1,v);vector<U> b;for(U x:r)for(U y:a)b.push_back(x+M*mulmod((y+v-x%v)%v,inv,v));r=move(b);M*=v;}
 if(M!=d)abort();return r;}
int main(int argc,char**argv){U c=stoull(argv[1]),hi=stoull(argv[2]),lo=argc>3?stoull(argv[3]):3;spf.resize(hi+2);for(U i=2;i<spf.size();i++)if(!spf[i]){spf[i]=i;if(i*i<spf.size())for(U j=i*i;j<spf.size();j+=i)if(!spf[j])spf[j]=i;}U qr=0,type=0,eq=0,allowed=0;for(U p=max<U>(3,lo);p<=hi;p++)if(spf[p]==p&&leg(c,p)==1){++qr;if(p%4!=1||leg((4+p-c%p)%p,p)!=1)continue;U r=sqrtmod(c%p,p),x=(1+r)%p,y=(1+p-r)%p;int a=leg((mulmod(x,x,p)+p-1)%p,p),b=leg((mulmod(y,y,p)+p-1)%p,p);if(!a||a!=b)abort();++type;U d=order(x,p,p-a),e=order(y,p,p-a);if(d!=e)continue;++eq;vector<U>valid;for(int sig:{-1,1})for(U j:roots(d,sig))if(T(j,x,p)==y&&T(j,y,p)==x)valid.push_back(j);sort(valid.begin(),valid.end());valid.erase(unique(valid.begin(),valid.end()),valid.end());if(!valid.empty()){++allowed;cout<<p<<' '<<d<<' '<<a;for(U j:valid)cout<<' '<<j;cout<<'\n';}}
cerr<<"DONE c="<<c<<" lo="<<lo<<" hi="<<hi<<" qr="<<qr<<" same_type="<<type<<" equal_order="<<eq<<" allowed="<<allowed<<'\n';}
