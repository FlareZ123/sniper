// Exact targeted old-criterion comparison; C++17.
// ./scan 10000 emits uncovered CSV rows to stdout, counts to stderr.
#include <bits/stdc++.h>
using namespace std; using ll=long long;
ll egcd(ll a,ll b,ll &x,ll &y){if(!b){x=1;y=0;return a;}ll u,v;ll g=egcd(b,a%b,u,v);x=v;y=u-a/b*v;return g;}
ll mod(ll a,ll b){return (a%b+b)%b;}
ll inv(ll a,ll b){if(b==1)return 0;ll x,y;assert(egcd(a,b,x,y)==1);return mod(x,b);}
ll spread(ll n,ll c,ll d){if(n<0)return -1;ll s=gcd(c,d);if(n%s)return -1;ll a=c/s,b=d/s;ll p=mod((n/s)*inv(a,b),b);if(n-c*p<0)return -1;ll q=(n-c*p)/d;return q/a*lcm(c,d);}
bool rep(ll n,ll c,ll d){return spread(n,c,d)>=0;}
bool adm(ll Z,ll w,ll m,ll a,ll b,ll bound=-1){
  // Negative bound means global. Source bound for the old A case is nonnegative.
  ll g=gcd(a,b);ll t0=mod(Z*inv(w%g,g),g);
  for(ll t=t0;t<m;t+=g){ll W=Z-t*w;if(W<0)break;if(rep(W,a,b)&&(t==0||rep(W+m*w,a,b)||(bound>=0&&bound<(m-t)*w)))return true;}
  return false;
}
int main(int argc,char**argv){
  int maxn=argc>1?atoi(argv[1]):2000;assert(maxn>=1 && maxn<=1000000);
  vector<vector<int>> divs(maxn+1);
  for(int d=1;d<=maxn;d++)for(int n=d;n<=maxn;n+=d)divs[n].push_back(d);
  ll cnt=0,caseA=0,caseB=0,oldA=0,oldB=0,rem=0;map<int,ll>mask;
  for(ll g=2;g*6<=maxn;g++)for(ll A=2;g*A*2<=maxn;A++)for(ll B=2;g*A*B<=maxn;B++)if(gcd(A,B)==1){
    ll a=g*A,b=g*B,L=g*A*B;
    for(ll j=1;(1+g*j)*(a+b+1)<L-a+1;j++){
      ll k=1+g*j,D=L-a,Q=(k-1)*B+1;if(Q>maxn)continue;vector<ll> cs;
      // c divides A*Q; products of divisors cover every divisor even if not coprime.
      for(ll e:divs[A])for(ll f:divs[Q]){
        ll c=e*f;
        if(c<=maxn-L&&c>1&&gcd(c,g)==1&&L%c!=0&&(D+c)%k==0)cs.push_back(c);
      }
      sort(cs.begin(),cs.end());cs.erase(unique(cs.begin(),cs.end()),cs.end());
      for(ll c:cs){
        ll C=L+c,T=C-a,U=C-b,h=T/k,N=C-h;
        if(h<a+b+c||2*h>=C||2*c>=C||2*max(a,b)>=C||gcd(g,h)>1||N%c||N%g||!rep(h-c-a-b,a,b)||rep(N,a,b))continue;
        for(ll d:divs[N]){
          ll Z=C-d;if(2*d>=C||d==1||gcd(g,d)>1)continue;
          ll ws[]={a,b,c,h,d},ts[]={L,T,U,N,Z};bool ok=1;
          for(ll w:ws)for(int e:divs[w]){int i=0,j=0;for(ll v:ws)i+=v%e==0;for(ll v:ts)j+=v%e==0;if(i>j){ok=0;break;}}
          if(!ok)continue;cnt++;
          bool rT=rep(T,c,d),rU=rep(U,c,d);caseA+=rT;caseB+=rU;
          assert(rT||rU);assert(g*lcm(c,d)<=N);assert(C/2-a-h>=0);
          bool ca=adm(Z,d,N/d,a,b,C/2-a-h);
          if(rT&&ca){oldA++;continue;}
          bool cb=false,longC=adm(Z,c,N/c,a,b),longD=adm(Z,d,N/d,a,b);
          if(rU)for(ll r=0;r*c<=U;r++){
            ll rest=U-r*c;if(rest%d)continue;ll s=rest/d;
            if((r==0||longD||adm(Z,c,r,a,b))&&(s==0||longC||adm(Z,d,s,a,b))){cb=true;break;}
          }
          if(cb){oldB++;continue;}
          rem++;int m=(rT?1:0)|(rU?2:0)|(longC?4:0)|(longD?8:0);mask[m]++;
          cout<<C<<","<<a<<","<<b<<","<<c<<","<<h<<","<<d<<" mask="<<m<<" g="<<g<<"\n";
        }
      }
    }
  }
  cerr<<"bound="<<maxn<<" total="<<cnt<<" T="<<caseA<<" U="<<caseB<<" oldA="<<oldA<<" oldB="<<oldB<<" remain="<<rem<<"\n";
  for(auto [k,v]:mask)cerr<<"mask "<<k<<" "<<v<<"\n";
}
