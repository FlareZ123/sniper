// Exact collision sieve for odd Desai profiles. Primitive numerator weights
// modulo 2^64, with all equal-key pairs compared using full integers.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <atomic>
#include <thread>
#include <filesystem>
#include <cstdio>
#include <unistd.h>
#include <stdexcept>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using U=uint64_t;
cpp_int gcd(cpp_int a,cpp_int b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){cpp_int r=a%b;a=b;b=r;}return a;}
U low64(cpp_int x){static cpp_int m=cpp_int(1)<<64;x%=m;if(x<0)x+=m;return x.convert_to<U>();}

// Native-endian scratch files, not part of the mathematical certificate.
// Equal keys always go into the same high-byte bucket.  Disk usage is 8N
// bytes, resident storage is bounded by the table plus buffered buckets
// and the worker vectors for individual buckets.
struct Sink {
 static constexpr int NB=256; static constexpr size_t CAP=8192;
 std::filesystem::path dir; array<vector<U>,NB> buf; array<FILE*,NB> f{};
 array<uint64_t,NB> cnt{}; array<vector<U>,NB> dups; array<uint64_t,NB> excess{};
 Sink(int n){dir=std::filesystem::temp_directory_path()/("desai17-buckets-"+to_string(getpid())+"-"+to_string(n));if(!std::filesystem::create_directory(dir))throw runtime_error("scratch directory already exists");for(int b=0;b<NB;++b){buf[b].reserve(CAP);f[b]=fopen(name(b).c_str(),"wb");if(!f[b])throw runtime_error("bucket open failed");}}
 string name(int b)const{return (dir/to_string(b)).string();}
 void flush(int b){if(!buf[b].empty()){if(fwrite(buf[b].data(),sizeof(U),buf[b].size(),f[b])!=buf[b].size())throw runtime_error("bucket write failed");buf[b].clear();}}
 void push(U v){int b=v>>56;buf[b].push_back(v);++cnt[b];if(buf[b].size()==CAP)flush(b);}
 void finish(uint64_t expected){uint64_t t=0;for(int b=0;b<NB;++b){flush(b);if(fclose(f[b]))throw runtime_error("bucket close failed");f[b]=nullptr;t+=cnt[b];assert(std::filesystem::file_size(name(b))==sizeof(U)*cnt[b]);}assert(t==expected);}
 void sort_one(int b){vector<U> v(cnt[b]);FILE* fp=fopen(name(b).c_str(),"rb");if(!fp)throw runtime_error("bucket read open failed");if(fread(v.data(),sizeof(U),v.size(),fp)!=v.size())throw runtime_error("bucket short read");assert(fgetc(fp)==EOF&&!ferror(fp));fclose(fp);for(U x:v)assert(int(x>>56)==b);sort(v.begin(),v.end());for(size_t i=1;i<v.size();++i)if(v[i]==v[i-1]){if(i<2||v[i]!=v[i-2])dups[b].push_back(v[i]);++excess[b];}std::filesystem::remove(name(b));}
 uint64_t collect(vector<U>& out,int workers){atomic<int> next{0};vector<thread> ts;for(int i=0;i<workers;++i)ts.emplace_back([&]{for(;;){int b=next.fetch_add(1);if(b>=NB)return;sort_one(b);}});for(auto&t:ts)t.join();uint64_t z=0;for(int b=0;b<NB;++b){z+=excess[b];out.insert(out.end(),dups[b].begin(),dups[b].end());}assert(is_sorted(out.begin(),out.end()));std::filesystem::remove(dir);return z;}
};
struct Table{vector<U> v;vector<array<uint16_t,8>> mult;};
struct Search{
 int n,k; vector<U> w,c,collisions; Sink* sink=nullptr; vector<vector<Table>> tab; vector<int> ls; unordered_map<U,vector<vector<int>>> hitlists;bool found=false;uint64_t total=0,sampled=0;cpp_int g;
 Search(int n,int k):n(n),k(k),w(n+1),c(n+1),tab(n+1,vector<Table>(2)){
  assert(k>=3&&k<=7);vector<cpp_int> f(n+1,1),v(n+1);for(int i=1;i<=n;++i)f[i]=f[i-1]*i;
  for(int i=0;i<=n;++i){v[i]=f[i]*f[n-i]*(n-2*i);g=gcd(g,v[i]);}assert(g>0);
  for(int i=0;i<=n;++i){assert(v[i]%g==0);w[i]=low64(v[i]/g);} array<uint16_t,8> m{};gentab(0,2,0,w,m);c[0]=1;
 }
 void gentab(int used,int lo,int odd,const vector<U>& v,array<uint16_t,8>& m){auto&t=tab[used][odd];t.v.insert(t.v.end(),v.begin(),v.end());t.mult.push_back(m);for(int l=lo;l<=min(k,n-used);++l){vector<U> nv(n-used-l+1);if(l%2){for(size_t i=0;i<nv.size();++i)nv[i]=v[i]+v[i+l];}else{for(size_t i=0;i<nv.size();++i)nv[i]=v[i]-v[i+l];}++m[l];gentab(used+l,l,odd^(l%2==0),nv,m);--m[l];}}
 cpp_int exact(const vector<int>& a) const{vector<cpp_int> p(n+1);p[0]=1;int d=0;for(int l:a){for(int i=d;i>=0;--i)p[i+l]+=(l%2?1:-1)*p[i];d+=l;}assert(d==n);vector<cpp_int> f(n+1,1);for(int i=1;i<=n;++i)f[i]=f[i-1]*i;cpp_int x=0;for(int i=0;i<=n;++i)x+=p[i]*f[i]*f[n-i]*(n-2*i);return x;}
 U dot(const U* v,int used)const{U x=0;const U*cp=c.data();for(int i=0;i<=used;++i)x+=cp[i]*v[i];return x;}
 void hit(U val,const array<uint16_t,8>& m,bool check){if(!check){if(n<=20||total%1000003==0){auto p=ls;for(int j=2;j<=k;++j)p.insert(p.end(),m[j],j);cpp_int x=exact(p);assert(x%g==0&&low64(x/g)==val);++sampled;}assert(sink);sink->push(val);++total;return;}if(!binary_search(collisions.begin(),collisions.end(),val))return;auto p=ls;for(int j=2;j<=k;++j)p.insert(p.end(),m[j],j);sort(p.begin(),p.end());cpp_int x=exact(p);assert(x%g==0&&low64(x/g)==val);auto&prev=hitlists[val];for(const auto&q:prev){if(exact(q)==x){cout<<"EXACT COLLISION mass="<<n<<" A:";for(int j:q)cout<<' '<<j;cout<<" B:";for(int j:p)cout<<' '<<j;cout<<"\n"<<flush;found=true;}else{cout<<"false modular hit n="<<n<<" key="<<val<<"\n"<<flush;}}prev.push_back(move(p));}
 void rec(int rem,int hi,int odd,bool check){if(found)return;int used=n-rem;const auto&t=tab[rem][odd^1];const U*v=t.v.data();for(size_t i=0;i<t.mult.size();++i){hit(dot(v,used),t.mult[i],check);if(found)return;v+=used+1;}for(int l=k+1;l<=min(hi,rem);++l){if(rem-l==1)continue;if(l%2){for(int j=used;j>=0;--j)c[j+l]+=c[j];}else{for(int j=used;j>=0;--j)c[j+l]-=c[j];}ls.push_back(l);rec(rem-l,l,odd^(l%2==0),check);ls.pop_back();if(l%2){for(int j=0;j<=used;++j)c[j+l]-=c[j];}else{for(int j=0;j<=used;++j)c[j+l]+=c[j];}if(found)return;}}
 size_t tablesize()const{size_t v=0;for(const auto&t:tab)for(const auto&r:t)v+=r.v.capacity()*sizeof(U)+r.mult.capacity()*sizeof(array<uint16_t,8>);return v;}
};
int main(int argc,char**argv){int lo=argc>1?stoi(argv[1]):131,hi=argc>2?stoi(argv[2]):136,k=argc>3?stoi(argv[3]):5;assert(lo>=2&&hi<=156&&lo<=hi);vector<U> even(hi+1),odd(hi+1);even[0]=1;for(int l=2;l<=hi;++l)for(int n=l;n<=hi;++n){if(l%2){even[n]+=even[n-l];odd[n]+=odd[n-l];}else{even[n]+=odd[n-l];odd[n]+=even[n-l];}}
 int workers=argc>4?stoi(argv[4]):4;assert(workers>=1&&workers<=16);
 U total=0;for(int n=lo;n<=hi;++n){auto start=chrono::steady_clock::now();Search s(n,k);Sink sink(n);s.sink=&sink;auto pre=chrono::steady_clock::now();s.rec(n,n,0,false);assert(s.total==odd[n]);sink.finish(s.total);s.sink=nullptr;auto mid=chrono::steady_clock::now();uint64_t dup=sink.collect(s.collisions,workers);
 if(dup){s.rec(n,n,0,true);if(s.found)return 2;}
 total+=s.total;cout<<"mass "<<n<<" odd "<<s.total<<" duplicate residues "<<dup<<" cumulative "<<total<<" exact sample checks "<<s.sampled<<" table_bytes "<<s.tablesize()<<" pre_s "<<chrono::duration<double>(pre-start).count()<<" enum_s "<<chrono::duration<double>(mid-pre).count()<<" full_s "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;}
 cout<<"No exact collision in searched equal-mass range.\n";
}
