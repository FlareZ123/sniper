// Exact all-three-common normal-form criterion census. C++17.
// g++ -O3 -std=c++17 all_common_tail_agent27.cpp -o scan && ./scan 100000
#include <bits/stdc++.h>
using namespace std; using ll=long long;
ll egcd(ll a,ll b,ll &x,ll &y){if(!b){x=1;y=0;return a;}ll u,v;ll g=egcd(b,a%b,u,v);x=v;y=u-a/b*v;return g;}
ll mod(ll a,ll b){return (a%b+b)%b;}
ll inv(ll a,ll b){if(b==1)return 0;ll x,y;assert(egcd(a,b,x,y)==1);return mod(x,b);}
// All c,d reps n=cp+dq: return weighted spread tJ, or -1 if none.
ll spread(ll n,ll c,ll d){if(n<0)return -1;ll s=gcd(c,d);if(n%s)return -1;ll a=c/s,b=d/s;ll p=mod((n/s)*inv(a,b),b);if(n-c*p<0)return -1;ll q=(n-c*p)/d;return q/a*lcm(c,d);}
bool rep(ll n,ll c,ll d){return spread(n,c,d)>=0;}
bool rep_set(ll n,const vector<ll>&w){if(n<0)return false;if(w.size()==1)return n%w[0]==0;if(w.size()==2)return rep(n,w[0],w[1]);ll g=0;for(ll x:w)g=gcd(g,x);if(n%g)return false;vector<ll>v(w.begin()+1,w.end());for(ll i=0;i*w[0]<=n;i++)if(rep_set(n-i*w[0],v))return true;return false;}
int c2(ll b,ll c,ll h,ll d,ll L,ll T,ll U,ll Z){vector<ll>w={h,d,c,b},v={L,T,U,Z};int bad=0;for(int m=1;m<16;m++){vector<ll>u;for(int i=0;i<4;i++)if(m>>i&1)u.push_back(w[i]);int count=0;for(ll t:v)count+=rep_set(t,u);if(count<(int)u.size())bad|=1<<m;}return bad;}
bool lattice(ll C,ll b,ll c,ll d,ll U,ll Z,bool swapcd=false){
  ll v=swapcd?d:c,w=swapcd?c:d;
  ll r0=gcd(b,v),r=gcd(r0,w),J0=lcm(b,v),E=w*(r0/r),F=max(0LL,J0-b-v),R=F+E;
  return min(U,Z)>F+E-w && 2*R<C+2*d && 2*(J0-b)<C+2*b && 2*(R+E-w)<C+2*c;
}
int main(int argc,char**argv){
  int maxn=argc>1?atoi(argv[1]):10000;
  assert(maxn>=1 && maxn<=10000000); // arithmetic and memory guard
  vector<vector<int>> divs(maxn+1);
  for(int d=1;d<=maxn;d++)for(int n=d;n<=maxn;n+=d)divs[n].push_back(d);
  ll total=0,badcnt=0,moncnt=0,compcnt=0,latcnt=0,uncovered=0;map<int,ll> badtypes;map<pair<int,int>,ll>stats;int printed=0;
  // A,B>=2 follows from the required semigroup gap.
  for(ll g=2;g*6<=maxn;g++)for(ll A=2;g*A*2<=maxn;A++)for(ll B=2;g*A*B<=maxn;B++)if(gcd(A,B)==1){
    ll a=g*A,b=g*B,L=g*A*B;
    if(2*max(a,b)>=maxn)continue;
    // c|T iff c|L-a. The c|L and unit cases are already established.
    for(ll c:divs[L-a]){
      ll C=L+c;if(C>maxn||2*c>=C||gcd(g,c)>1||2*max(a,b)>=C||L%c==0||c==1)continue;
      ll T=C-a,U=C-b;
      for(ll h:divs[T]){
        ll N=C-h;if(h<a+b+c||2*h>=C||gcd(g,h)>1||(h-c)%g||!rep(h-c-a-b,a,b)||rep(N,a,b))continue;
        for(ll d:divs[T]){
          ll Z=C-d;if(2*d>=C||d==1||gcd(g,d)>1)continue;
          ll ws[]={a,b,c,h,d},ts[]={L,T,U,N,Z};bool ok=1;
          // Only divisors of denominator weights need regularity tests.
          for(ll w:ws)for(int e:divs[w]){int i=0,j=0;for(ll v:ws)i+=v%e==0;for(ll v:ts)j+=v%e==0;if(i>j){ok=0;break;}}
          if(!ok)continue;total++;
          int bad=c2(b,c,h,d,L,T,U,Z);if(!bad)continue;badcnt++;badtypes[bad]++;
          ll sp=spread(N,c,d);if(2*sp>C-2*b){moncnt++;continue;}
          if(lattice(C,b,c,d,U,Z)||lattice(C,b,c,d,U,Z,true)){latcnt++;continue;}
          bool comp=false;
          for(auto [u,v,w]:{tuple<ll,ll,ll>{c,d,h},{c,h,d},{h,d,c}})
            if(N%w==0&&(rep(U,u,v)||rep(Z,u,v)))comp=true;
          if(comp){compcnt++;if(printed++<50)cout<<"compression "<<C<<","<<a<<","<<b<<","<<c<<","<<h<<","<<d<<" spread="<<sp<<" R="<<T/lcm(c,d)<<" g="<<g<<" masks="<<bad<<"\n";continue;}
          uncovered++;stats[{int(T/lcm(c,d)),int(g)}]++;
          if(printed++<50)cout<<C<<","<<a<<","<<b<<","<<c<<","<<h<<","<<d<<" spread="<<sp<<" R="<<T/lcm(c,d)<<" g="<<g<<" masks="<<bad<<"\n";
        }
      }
    }
  }
  cerr<<"bound="<<maxn<<" total="<<total<<" c2bad="<<badcnt<<" mon="<<moncnt<<" lattice="<<latcnt<<" comp="<<compcnt<<" remain="<<uncovered<<"\n";
  for(auto [k,v]:badtypes)cerr<<"bad mask "<<k<<" "<<v<<"\n";
  for(auto [k,v]:stats)cerr<<"R,g "<<k.first<<","<<k.second<<": "<<v<<"\n";
}
