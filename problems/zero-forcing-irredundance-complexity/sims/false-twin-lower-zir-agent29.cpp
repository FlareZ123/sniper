// Exact independent subset oracle for false-twin blowup lower ZIr theorem.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using U=uint32_t;
using V=std::vector<U>;
int pc(U s){return __builtin_popcount(s);}
int ix(U s){return __builtin_ctz(s);}
U low(U s){return s&-s;}
int alpha(const V& a){int r=0;for(U s=0;s<(1u<<a.size());++s){bool ok=true;for(U b=s;b;b-=low(b))if(a[ix(b)]&s){ok=false;break;}if(ok)r=std::max(r,pc(s));}return r;}
V blowup(const V& a,int t){V b;for(U m:a){U z=0;for(U q=m;q;q-=low(q))z|=((1u<<t)-1)<<(ix(q)*t);for(int j=0;j<t;++j)b.push_back(z);}return b;}
std::pair<int,uint64_t> check(const V& a,int t){
  int n=a.size(),N=n*t,A=alpha(a),tau=n-A;assert(N<31);V b=blowup(a,t);U all=(1u<<N)-1;
  V cl(all+1);std::vector<uint8_t> ir(all+1);
  for(U s=all;;--s){cl[s]=s;for(U q=s;q;q-=low(q)){U w=b[ix(q)]&~s;if(w&&!(w&(w-1))){cl[s]=cl[s|w];break;}}if(!s)break;}
  for(U s=0;s<=all;++s){bool ok=true;for(U q=s;q;q-=low(q)){U x=low(q);if(cl[s^x]&x){ok=false;break;}}ir[s]=ok;}
  int best=N;uint64_t maximal=0;
  for(U s=0;s<=all;++s)if(ir[s]){bool max=true;for(U q=all^s;q;q-=low(q))if(ir[s|low(q)]){max=false;break;}if(!max)continue;
    ++maximal;U E=0;bool allfull=true;for(int i=0;i<n;++i){int k=pc((s>>(i*t))&((1u<<t)-1));assert(!k||k>=t-2);if(!k)E|=1u<<i;else if(k<t)allfull=false;}
    for(U q=E;q;q-=low(q))assert(!(a[ix(q)]&E));
    if(pc(E)==A)assert(allfull);
    assert(pc(s)>=(t-2)*tau);best=std::min(best,pc(s));
  }
  assert(best<=t*tau);if(t>=2*(tau+1))assert(best==t*tau);
  return {best,maximal};
}
int main(){uint64_t total=0,cases=0;for(auto [n,t]:std::vector<std::pair<int,int>>{{2,3},{2,5},{2,6},{2,9},{3,3},{3,4},{3,5},{3,7},{4,3},{4,4},{4,5},{5,3}}){
  int e=n*(n-1)/2;uint64_t c=0,m=0;int gap=0;
  for(U mask=0;mask<(1u<<e);++mask){V a(n);int k=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if(mask>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}if(std::find(a.begin(),a.end(),0)!=a.end())continue;
    auto [best,maximal]=check(a,t);c++;m+=maximal;gap=std::max(gap,t*(n-alpha(a))-best);
  }cases+=c;total+=m;std::cout<<n<<" "<<t<<" "<<c<<" "<<m<<" "<<gap<<std::endl;
 }std::cout<<"PASS "<<cases<<" labeled base graphs, "<<total<<" maximal ZIr sets\n";
}
