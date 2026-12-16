// Independent primitive collision census via local reduced-divisor joins.
// g++ -O3 -std=c++20 -pthread ratio.cpp -o ratio
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <mutex>
#include <numeric>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>
using U=uint64_t; using W=__uint128_t;
struct State{W v; U code;};
struct Local{U p,power; int e; std::vector<W> v;};
struct Counts{U candidate=0, rejected=0, pairs=0; W types=0, scans=0;};
U B; std::vector<std::vector<Local>> L; std::vector<std::pair<int,int>> jobs; std::atomic<size_t> cursor{0}; std::mutex out;
std::string str(W x){std::string s;do{s.push_back('0'+x%10);x/=10;}while(x);std::reverse(s.begin(),s.end());return s;}
W gcd(W a,W b){while(b){W r=a%b;a=b;b=r;}return a;}
// Generate ordinary partitions in decreasing part lengths; count killed elements
// by summing min(j,part) directly, rather than accumulating conjugate heights.
void partitions(int rem,int cap,std::vector<int>& parts,const std::vector<W>& pw,std::vector<W>& out){
 if(!rem){W s=1,old=1;for(int j=1;j<=parts[0];++j){int k=0;for(int a:parts)k+=std::min(j,a);W cur=pw[k];s+=pw[j]*(cur-old);old=cur;}out.push_back(s);return;}
 for(int a=std::min(rem,cap);a>=1;--a){parts.push_back(a);partitions(rem-a,a,parts,pw,out);parts.pop_back();}
}
std::vector<W> local(U p,int e){std::vector<W> pw(e+1,1),v;for(int j=1;j<=e;++j)pw[j]=pw[j-1]*p;std::vector<int> parts;partitions(e,e,parts,pw,v);std::sort(v.begin(),v.end());assert(std::adjacent_find(v.begin(),v.end())==v.end());return v;}
// Necessary size inequality for each primitive component. e=2,3 all pairs coprime.
bool viable(U p,int e,W m2){W q=p;if((q-1)*q*q>=m2)return false;if(e==2){W a=q*q*q*q-q*q*q+q*q-q+1;return a<m2;}if(e==3){W a=q*q*q*q*q-q*q*q*q+q*q*q-q+1;return a<m2;}return true;}
bool diff(U a,U b,const std::vector<const Local*>& fs){for(auto f:fs){U k=f->v.size();if(a%k==b%k)return false;a/=k;b/=k;}return true;}
void found(U n,const std::vector<const Local*>& fs,U x,U y,size_t i,size_t j,W value,Counts& c){
 if(!diff(x,y,fs))return;
 ++c.pairs;std::lock_guard<std::mutex> g(out);std::cout<<"PAIR n="<<n<<" psi="<<str(value)<<" factors=";for(auto f:fs)std::cout<<f->p<<"^"<<f->e<<",";std::cout<<" prefix_codes="<<x<<","<<y<<" final_indices="<<i<<","<<j<<std::endl;
}
// A primitive equality a*x=b*y, a<b, forces b/g | x and y=(x/(b/g))*(a/g).
// If the prefix is smaller, reverse the join; earlier digits must all differ.
void join(U n,const std::vector<State>& A,const Local& f,const std::vector<const Local*>& fs,Counts& c){
 const auto& V=f.v;size_t m=A.size(),k=V.size();W maxA=A.back().v,maxV=V.back();
 if(k<=m){for(size_t i=0;i<k;++i)for(size_t j=i+1;j<k;++j){W g=gcd(V[i],V[j]),a=V[i]/g,b=V[j]/g;if(b>maxA)continue;
  auto it=std::lower_bound(A.begin(),A.end(),b,[](State s,W v){return s.v<v;});for(;it!=A.end();++it){++c.scans;if(it->v%b)continue;W y=it->v/b*a;auto jt=std::lower_bound(A.begin(),A.end(),y,[](State s,W v){return s.v<v;});for(;jt!=A.end()&&jt->v==y;++jt)found(n,fs,it->code,jt->code,i,j,it->v*V[i],c);}
 }}else{for(size_t i=0;i<m;++i)for(size_t j=i+1;j<m;++j){if(A[i].v==A[j].v||!diff(A[i].code,A[j].code,fs))continue;W g=gcd(A[i].v,A[j].v),a=A[i].v/g,b=A[j].v/g;if(b>maxV)continue;
  for(auto it=std::lower_bound(V.begin(),V.end(),b);it!=V.end();++it){++c.scans;if(*it%b)continue;W y=*it/b*a;auto jt=std::lower_bound(V.begin(),V.end(),y);if(jt!=V.end()&&*jt==y)found(n,fs,A[i].code,A[j].code,it-V.begin(),jt-V.begin(),A[i].v*(*it),c);}
 }}
}
void walk(U n,int start,const std::vector<State>& A,std::vector<const Local*>& fs,Counts& c){
 U rem=B/n;
 for(int pi=start;pi<(int)L.size();++pi){if(L[pi].empty())continue;U p=L[pi][0].p;if(p>rem/p)break;
  for(const Local& f:L[pi]){if(f.power>rem)break;U nn=n*f.power;
   bool ok=viable(f.p,f.e,W(n)*n);if(ok)for(auto x:fs){U m=nn/x->power;if(!viable(x->p,x->e,W(m)*m)){ok=false;break;}}
   if(ok){++c.candidate;c.types+=W(A.size())*f.v.size();join(nn,A,f,fs,c);}else ++c.rejected;
   // Prefixes that fail a current size test may become feasible after extension.
   int next=pi+1;while(next<(int)L.size()&&L[next].empty())++next;
   if(next<(int)L.size()&&L[next][0].p<=B/nn/L[next][0].p){std::vector<State> ext;ext.reserve(A.size()*f.v.size());for(size_t j=0;j<f.v.size();++j)for(auto s:A)ext.push_back({s.v*f.v[j],s.code+U(A.size())*j});std::sort(ext.begin(),ext.end(),[](State a,State b){return a.v<b.v;});fs.push_back(&f);walk(nn,next,ext,fs,c);fs.pop_back();}
  }
 }
}
int main(int argc,char**argv){B=argc>1?std::stoull(argv[1]):10000000000000000ULL;int nt=argc>2?std::stoi(argv[2]):4;if(B<36||B>10000000000000000ULL||nt<1||nt>16)return 2;
 // Every primitive prime <10001 for B<=10^16, as proved in the manuscript.
 std::vector<bool> sieve(10001,true);sieve[0]=sieve[1]=false;for(int p=2;p<=10000;++p)if(sieve[p]){if(p<=10000/p)for(int j=p*p;j<=10000;j+=p)sieve[j]=false;std::vector<Local> v;U pp=U(p)*p;for(int e=2;pp<=B/4;++e){U m=B/pp;if(viable(p,e,W(m)*m))v.push_back({U(p),pp,e,local(p,e)});if(pp>B/4/p)break;pp*=p;}if(!v.empty())L.push_back(std::move(v));}
 // Global viability is monotone in exponent except potentially the e=3 strengthening,
 // so the first retained exponent need not be two. Every globally viable component
 // is retained. The next-prime test uses the next prime squared, a lower bound
 // on all subsequent component powers.
 for(int i=0;i<(int)L.size();++i)for(int j=0;j<(int)L[i].size();++j)if(i+1<(int)L.size()&&L[i+1][0].p<=B/L[i][j].power/L[i+1][0].p)jobs.emplace_back(i,j);
 std::vector<Counts> counts(nt);std::vector<std::thread> pool;for(int t=0;t<nt;++t)pool.emplace_back([&,t]{for(;;){size_t k=cursor.fetch_add(1);if(k>=jobs.size())break;auto [i,j]=jobs[k];const Local& f=L[i][j];std::vector<State>A;for(size_t x=0;x<f.v.size();++x)A.push_back({f.v[x],x});std::vector<const Local*> fs{&f};walk(f.power,i+1,A,fs,counts[t]);}});for(auto&t:pool)t.join();Counts c;for(auto x:counts){c.candidate+=x.candidate;c.rejected+=x.rejected;c.pairs+=x.pairs;c.types+=x.types;c.scans+=x.scans;}std::cout<<"TOTAL B="<<B<<" primes="<<L.size()<<" jobs="<<jobs.size()<<" candidate="<<c.candidate<<" rejected="<<c.rejected<<" types="<<str(c.types)<<" scans="<<str(c.scans)<<" primitive_pairs="<<c.pairs<<"\n";
}
