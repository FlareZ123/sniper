// Exact certificate for reciprocal nonoptimality in B_7 sets.
// g++ -O3 -march=native -std=c++17 reciprocal-b7-agent25.cpp -o check
// ./check greedy L R; ./check gap; ./check comparison (without -DNDEBUG).
// Greedy checks are split to fit time budgets; cover 2<=L<=R<=22.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using I=int64_t; using U=uint64_t; using A=vector<I>;
const A G={0,1,8,57,256,1153,4181,14180,47381,115267,307214,737909,1682367,3850940,8557010,18311575,37925058,61662056,126256554,213334340,403304529,662242784,1138087979};
const A ALT={0,1,8,57,256,1153,4181,14180,47381,115267,307214,737909,1682367,3850940,8917818,15166866,34595828,62348592,117620595,197470189,400807866,645745790,1096707032};
constexpr I GAP=292032538;
struct Bits{
 I lo,hi; vector<U>b;
 Bits(I l,I r):lo(l),hi(r),b((r-l+64)/64,0){assert(r>=l);}
 void set(I x){assert(x>=lo&&x<=hi);I y=x-lo;b[y>>6]|=1ULL<<(y&63);}
 void add(const Bits&src,I offset){
  I delta=src.lo+offset-lo;assert(delta>=0&&src.hi+offset<=hi);I w=delta>>6;int sh=delta&63;
  if(!sh){for(I i=0;i<I(src.b.size());i++)b[w+i]|=src.b[i];}
  else{I n=src.b.size();if(w+n<I(b.size())){for(I i=0;i<n;i++){U v=src.b[i];b[w+i]|=v<<sh;b[w+i+1]|=v>>(64-sh);}}else{for(I i=0;i<n-1;i++){U v=src.b[i];b[w+i]|=v<<sh;b[w+i+1]|=v>>(64-sh);}b[w+n-1]|=src.b[n-1]<<sh;}}
 }
 I first_hole(I x)const{
  if(x>hi)return x;assert(x>=lo);I j=(x-lo)>>6;int shift=(x-lo)&63;U v=~b[j]&(~0ULL<<shift);
  while(1){if(v)return min<I>(hi+1,lo+64*j+__builtin_ctzll(v));if(++j>=I(b.size()))return hi+1;v=~b[j];}
 }
};
Bits signed_set(const A&a,int p,int n){
 assert(!a.empty()&&a[0]==0&&is_sorted(a.begin(),a.end())&&adjacent_find(a.begin(),a.end())==a.end());
 Bits D(0,0);D.set(0);I m=a.back();
 for(int k=0;k<p+n;k++){bool positive=k<p;Bits E(D.lo-(positive?0:m),D.hi+(positive?m:0));for(I w:a)E.add(D,positive?w:-w);D=move(E);}return D;
}
vector<A>sums(const A&a,int h){
 assert(!a.empty()&&a[0]==0&&is_sorted(a.begin(),a.end())&&adjacent_find(a.begin(),a.end())==a.end());
 vector<A>s(h+1);s[0]={0};for(auto x:a)for(int k=1;k<=h;k++)for(auto z:s[k-1])s[k].push_back(z+x);
 for(auto&v:s){sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());}return s;
}
bool forbidden_other(const vector<A>&s,I x,int h){
 for(int q=2;q<=h;q++){if(q*x>s[h].back())break;auto &u=s[h],&v=s[h-q];size_t j=0;for(I z:v){I target=z+q*x;auto it=lower_bound(u.begin()+j,u.end(),target);if(it==u.end())break;j=it-u.begin();if(*it==target)return true;}}return false;
}
I next(const A&a,int h){
 auto b=signed_set(a,h,h-1);auto s=sums(a,h);I x=a.back()+1;
 while(1){x=b.first_hole(x);if(!forbidden_other(s,x,h))return x;++x;}
}
struct Rat{
 cpp_int n,d;
 Rat(cpp_int a=0,cpp_int b=1):n(a),d(b){assert(b>0);}
 Rat operator+(const Rat&b)const{return Rat(n*b.d+b.n*d,d*b.d);}
 Rat operator-(const Rat&b)const{return Rat(n*b.d-b.n*d,d*b.d);}
 bool operator<(const Rat&b)const{return n*b.d<b.n*d;}
};
cpp_int ipow(I x,int p){cpp_int r=1;while(p--)r*=x;return r;}
I choose(int n,int k){if(k<0||k>n||n<0)return 0;I z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
Rat sum(const A&a){Rat r;for(I x:a)r=r+Rat(1,x+1);return r;}
void count_bound(){
 const A coeff={1,4,34,88,241,340,300,144};
 for(int k=0;k<=7;k++){I D=0,v=0;for(int i=0;i<=3;i++)for(int j=0;j<=4;j++)D+=choose(k,i)*choose(k-i,j)*choose(3,i)*choose(4,j);for(I x:coeff){assert(x>=0);v=v*k+x;}assert(v==144*D);}
}
void comparison(){
 count_bound();sums(G,7);sums(ALT,7);
 const I K=G.size(),N=100,m=G.back(),C=1008;Rat T;
 for(I k=K;k<N;k++){Rat a(1,m+GAP*(k-K+1)+1),b(C,ipow(k,7));T=T+(a<b?a:b);}
 T=T+Rat(C,6*ipow(N-1,6));assert(Rat(3,10000000000LL)<sum(ALT)-sum(G)-T);
 cout<<"PASS B7 uniqueness, signed count polynomial, exact reciprocal gap > 3/10^10\n";
}
int main(int argc,char**argv){
 assert(argc>=2);string task=argv[1];assert(G[0]==0&&G[1]==1);
 if(task=="greedy"){assert(argc==4);int l=stoi(argv[2]),r=stoi(argv[3]);assert(2<=l&&l<=r&&r<int(G.size()));for(int k=l;k<=r;k++){A a(G.begin(),G.begin()+k);assert(next(a,7)==G[k]);cout<<"PASS greedy g["<<k<<"]="<<G[k]<<endl;}}
 else if(task=="gap"){assert(argc==2);A a(G.begin(),G.end()-1);assert(signed_set(a,6,6).first_hole(1)==GAP);cout<<"PASS signed-gap "<<GAP<<endl;}
 else if(task=="comparison"){assert(argc==2);comparison();}
 else assert(false);
}
