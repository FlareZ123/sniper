// Exact finite covering of signed endpoint distances 1 <= r <= R <= 32.
// Depends on the analytic reduction in rank-two-distance-agent17.md.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
struct Counts { I pairs=0, resonant=0, divs=0, qgate=0, dgate=0, profile=0, sign=0; };
vector<int> spf;
void init(int M){spf.resize(M+1);for(int i=2;i<=M;i++)if(!spf[i]){spf[i]=i;if((I)i*i<=M)for(I j=(I)i*i;j<=M;j+=i)if(!spf[j])spf[j]=i;}}
void factor(I x,vector<pair<int,int>>& f){assert(x>0 && x<(I)spf.size());while(x>1){int p=spf[x],e=0;do{x/=p;++e;}while(x>1 && x%p==0);auto it=find_if(f.begin(),f.end(),[&](auto v){return v.first==p;});if(it==f.end())f.push_back({p,e});else it->second+=e;}}
I g128(W a,I b){assert(b>0);return gcd((I)(a%b),b);}
string ws(W x){if(!x)return "0";bool n=x<0;if(n)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(n)s.push_back('-');reverse(s.begin(),s.end());return s;}
void check(I r,I n,I e,I q,Counts& c){
  ++c.divs;
  if(q<3201 || q%2==0 || q>=8001*r*r || q<=r*r || gcd(q,r)!=1 || gcd(q,e)!=1)return;
  if(n && (n*q>=1296*r*r || 9*q<=100000*n))return;
  ++c.qgate;
  I F=r*r+n*q, U=(2*q-r)*(4*q-r);
  W nd=(W)(8*q-6*r-n)*e+2*(W)U;
  if(nd%(2*F))return;
  I D=(I)(nd/(2*F));assert((W)D*2*F==nd);
  if(D<=100000 || D%2==0 || gcd(D,q)!=1 || gcd(D,e)!=1)return;
  if((W)144*r*r*D<=(W)q*q || (W)e*e*D>=(W)5184*q*q)return;
  if(1000*r<=q && ((W)100*r*r*D<=(W)q*q || (W)e*e*D>=(W)4624*q*q))return;
  if((W)e*4>=q)return;
  if((W)e*(r*(W)D+e)>=221*(W)q*q)return;
  if(((W)e*e-(W)D*D*r*r)%q)return;
  if((W)(2*(W)D*q+e)*F!=(W)U*(e+2*q))return;
  ++c.dgate;
  W en=(W)e*(e+2*q);I g=g128(en,F);I t=F/g;W cc=en/g;
  assert(cc>0 && t>0 && g128(cc,t)==1);
  if(g128(cc,D)!=1 || gcd(t,q)!=1)return;
  if((W)(D-1)*(D-2)%cc || ((W)e+(W)q*(4-2*(W)D))%cc)return;
  W H=(W)D*D*t-cc;
  if(H<=10000000 || H%q || (W)D*D*t<=199990*cc)return;
  ++c.profile;
  for(int s:{1,-1}){
    I k=s*(3*q-r);
    if(s<0 && (D>=5*q || n==0))continue;
    if((W)e*((3*q-k)*(W)D+e)>=221*(W)q*q)continue;
    ++c.sign;
    cout<<r<<' '<<n<<' '<<e<<' '<<q<<' '<<D<<' '<<k<<' '<<ws(cc)<<' '<<t<<' '<<ws(H)<<'\n';
  }
}
void enumDiv(const vector<pair<int,int>>& fs,size_t pos,I x,I lo,I hi,I r,I n,I e,Counts& c){
  if(pos==fs.size()){if(x>=lo)check(r,n,e,x,c);return;}
  auto [p,a]=fs[pos];for(int j=0;j<=a;j++){if(x>hi)break;enumDiv(fs,pos+1,x,lo,hi,r,n,e,c);if(j<a){if(x>hi/p)break;x*=p;}}
}
int main(int argc,char**argv){
  int R=argc>1?atoi(argv[1]):32;assert(1<=R && R<=32);
  // Each nonzero linear factor is bounded by (8R+R)*864R+2R^2 < 8e6 for R<=32.
  init(9*864*R*R+2*R*R+1);
  Counts total;
  for(I r=1;r<=R;r++){
    Counts c;
    for(I n=0;n==0 || 100000*n*n<11664*r*r;n++){
      I lo=3201,hi=8001*r*r-1;
      if(n){lo=max(lo,100000*n/9+1);hi=min(hi,(1296*r*r-1)/n);}
      if(lo>hi)continue;
      I emax=(n?864:32)*r-1;
      for(I e=1;e<=emax;e++){
        ++c.pairs;
        I a=(4*r+n)*e-2*r*r,b=(8*r+n)*e-2*r*r;
        if(!a || !b){
          ++c.resonant;
          // n=0: exact terminal families already covered by NearResonance17.
          if(n==0)continue;
          for(I q=lo|1;q<=hi;q+=2)check(r,n,e,q,c);
          continue;
        }
        vector<pair<int,int>> fs;factor(abs(a),fs);factor(abs(b),fs);
        enumDiv(fs,0,1,lo,hi,r,n,e,c);
      }
    }
    cerr<<"r="<<r<<" pairs="<<c.pairs<<" resonant="<<c.resonant<<" divisors="<<c.divs<<" qgate="<<c.qgate<<" Dgate="<<c.dgate<<" profiles="<<c.profile<<" signs="<<c.sign<<'\n';
    total.pairs+=c.pairs;total.resonant+=c.resonant;total.divs+=c.divs;total.qgate+=c.qgate;total.dgate+=c.dgate;total.profile+=c.profile;total.sign+=c.sign;
  }
  cerr<<"TOTAL pairs="<<total.pairs<<" resonant="<<total.resonant<<" divisors="<<total.divs<<" qgate="<<total.qgate<<" Dgate="<<total.dgate<<" profiles="<<total.profile<<" signs="<<total.sign<<'\n';
}
