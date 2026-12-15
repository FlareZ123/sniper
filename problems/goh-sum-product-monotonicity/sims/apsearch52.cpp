#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using ll=long long; using I=__int128_t;
ll floor_div(I a,ll b){I q=a/b,r=a%b;return (ll)(q-(r<0));}
ll mod(I a,ll b){I r=a%b;return (ll)(r<0?r+b:r);}
ll invmod(ll a,ll b){if(b==1)return 0;for(ll j=1;j<b;++j)if(a*j%b==1)return j;abort();}
struct T{ll n,d;int c;};
struct Model{vector<ll>A;ll p;int base;vector<T>terms;};
Model make(int a,int d,int k){
  Model m; m.p=1;m.base=0;
  for(int j=0;j<k;j++){m.A.push_back(a+j*d);ll x=m.A.back();I p=(I)m.p/gcd(m.p,x)*x;if(p>9000000000000000000LL){m.p=0;return m;}m.p=(ll)p;}
  vector<ll>L(1<<k,1);vector<int>lo(1<<k,k),hi(1<<k,-1);map<pair<ll,ll>,int>C;
  for(int mask=1;mask<(1<<k);mask++){
    int j=__builtin_ctz(mask), prev=mask&(mask-1);L[mask]=lcm(L[prev],m.A[j]);lo[mask]=j;hi[mask]=max(j,hi[prev]);
    ll l=L[mask];ll t=mod((I)a*a*invmod(l%d,d),d);
    I U=((I)m.A.back()*m.A[lo[mask]]-(I)l*t)/d,V=((I)l*t-(I)a*m.A[hi[mask]])/d;
    int c=__builtin_popcount(mask)%2?1:-1;
    for(I w:{U,V}){m.base+=c*floor_div(w,l);ll r=mod(w,l);if(r){ll g=gcd(r,l);C[{r/g,l/g}]+=c;}}
  }
  for(auto [r,c]:C)if(c)m.terms.push_back({r.first,r.second,c});return m;
}
int eval(const Model&m,ll h){int z=m.base;for(auto t:m.terms)if(mod((I)h*t.n,t.d)>=t.d-t.n)z+=t.c;return z;}
vector<ll> primepowers(ll n){vector<ll>v;for(ll p=2;p<=n/p;p+=(p==2?1:2))if(n%p==0){ll q=1;while(n%p==0){n/=p;q*=p;}v.push_back(q);}if(n>1)v.push_back(n);return v;}
ll egcd(ll a,ll b,ll &x,ll &y){if(!b){x=1;y=0;return a;}ll q=a/b,u,v;ll g=egcd(b,a%b,u,v);x=v;y=u-q*v;return g;}
ll invlarge(ll a,ll b){ll x,y;ll g=egcd(a,b,x,y);assert(g==1);return mod(x,b);}
int optimize(Model&m,mt19937_64&rng,int restarts,int rounds,ll&besth){
  vector<ll> pp=primepowers(m.p),bases;for(ll q:pp){ll b=m.p/q;b=mod((I)b*invlarge(b%q,q),m.p);bases.push_back(b);}
  int best=eval(m,0);besth=0;
  for(int j=0;j<restarts;j++){
    vector<ll>x;ll h=0;for(int i=0;i<(int)pp.size();i++){ll q=pp[i];ll r=(j==0?0:j==1?q-1:rng()%q);x.push_back(r);h=mod((I)h+(I)r*bases[i],m.p);}
    int cur=eval(m,h);if(cur<best){best=cur;besth=h;}
    for(int r=0;r<rounds;r++){
      bool changed=false;vector<int>order(pp.size());iota(order.begin(),order.end(),0);shuffle(order.begin(),order.end(),rng);
      for(int i:order){ll q=pp[i],old=x[i],h0=h;int local=cur;ll bestr=old,hh=h;
        for(ll y=0;y<q;y++){if(y==old)continue;ll cand=mod((I)h0+(I)(y-old)*bases[i],m.p);int z=eval(m,cand);if(z<local){local=z;bestr=y;hh=cand;}}
        if(local<cur){cur=local;h=hh;x[i]=bestr;changed=true;if(cur<best){best=cur;besth=h;}}
      }if(!changed)break;
    }
  }
  return best;
}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):7;int aa=argc>2?atoi(argv[2]):50,dd=argc>3?atoi(argv[3]):25;int restarts=argc>4?atoi(argv[4]):8;int alo=argc>5?atoi(argv[5]):1;mt19937_64 rng(52);int glob=100000;ll gh=0;int ga=0,gd=0,nt=0;auto start=chrono::steady_clock::now();
  for(int a=alo;a<=aa;a++)for(int d=1;d<=dd;d++){if(gcd(a,d)!=1)continue;Model m=make(a,d,k);if(!m.p)continue;ll h;int best;nt++;
    if(m.p<=10000){best=100000;for(ll i=0;i<m.p;i++){int z=eval(m,i);if(z<best){best=z;h=i;}}}else best=optimize(m,rng,restarts,4,h);
    if(best<glob){glob=best;ga=a;gd=d;gh=h;cerr<<"record k="<<k<<" a="<<a<<" d="<<d<<" h="<<h<<" p="<<m.p<<" delta="<<best<<" models="<<nt<<endl;}
    if(best<0){cout<<k<<" "<<a<<" "<<d<<" "<<h<<" "<<best<<endl;return 0;}
  }
  cerr<<"done "<<k<<" models="<<nt<<" best="<<glob<<" a="<<ga<<" d="<<gd<<" h="<<gh<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
