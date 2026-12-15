// Exact independent witness validation and induced submatrix embeddings.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using U=uint64_t;
int pc(U x){return std::popcount(x);}int first(U x){assert(x);return std::countr_zero(x);}U bit(int i){assert(0<=i&&i<64);return U(1)<<i;}U full(int n){assert(0<=n&&n<=64);return n==64?~U(0):bit(n)-1;}
struct Mat{
 int n,m;std::vector<U> r,c;
 Mat(int n,int m,std::vector<U> r):n(n),m(m),r(r),c(m){assert(n<=63&&m<=63&&int(r.size())==n);for(int i=0;i<n;i++){assert(!(r[i]&~full(m)));for(U v=r[i];v;v&=v-1)c[first(v)]|=bit(i);}}
 Mat trans()const{return Mat(m,n,c);}
};
// Backtrack on partial injective row/column maps. Domains contain every
// possible image consistent with assigned vertices, minus used images.
struct Match{
 const Mat &a,&b;std::vector<U> initial;std::vector<int> image;
 Match(const Mat&a,const Mat&b):a(a),b(b),initial(a.n+a.m),image(a.n+a.m,-1){
  for(int i=0;i<a.n;i++)for(int k=0;k<b.n;k++){int p=pc(a.r[i]),q=pc(b.r[k]);if(p<=q&&a.m-p<=b.m-q)initial[i]|=bit(k);}
  for(int j=0;j<a.m;j++)for(int k=0;k<b.m;k++){int p=pc(a.c[j]),q=pc(b.c[k]);if(p<=q&&a.n-p<=b.n-q)initial[a.n+j]|=bit(k);}
 }
 bool go(std::vector<U> d,int left){
  if(!left){for(int i=0;i<a.n;i++)for(int j=0;j<a.m;j++)assert(((a.r[i]>>j)&1)==((b.r[image[i]]>>image[a.n+j])&1));return true;}
  int t=-1,best=65;for(int i=0;i<a.n+a.m;i++)if(image[i]<0){int k=pc(d[i]);if(!k)return false;if(k<best){best=k;t=i;}}
  assert(t>=0);bool row=t<a.n;for(U u=d[t];u;u&=u-1){int v=first(u);image[t]=v;auto dd=d;bool ok=true;
   for(int i=0;i<a.n+a.m;i++)if(image[i]<0){
    if((i<a.n)==row){
     dd[i]&=~bit(v);
     // Exact counts for two rows (or columns) restricted to the selected
     // columns (or rows) cannot exceed counts in the whole host.
     U x=row?a.r[t]:a.c[t-a.n],y=row?a.r[i]:a.c[i-a.n],X=row?b.r[v]:b.c[v];int as=row?a.m:a.n,bs=row?b.m:b.n;
     int p11=pc(x&y),p10=pc(x&~y),p01=pc(y&~x),p00=as-p11-p10-p01;
     for(U w=dd[i];w;w&=w-1){int z=first(w);U Y=row?b.r[z]:b.c[z];int q11=pc(X&Y),q10=pc(X&~Y),q01=pc(Y&~X),q00=bs-q11-q10-q01;if(p11>q11||p10>q10||p01>q01||p00>q00)dd[i]&=~bit(z);}
    }else{
     bool val=row?(a.r[t]>>(i-a.n)&1):(a.r[i]>>(t-a.n)&1);U adj=row?b.r[v]:b.c[v];dd[i]&=val?adj:~adj;
    }
    if(!dd[i]){ok=false;break;}
   }
   if(ok&&go(std::move(dd),left-1))return true;image[t]=-1;
  }
  return false;
 }
 bool run(){if(a.n>b.n||a.m>b.m)return false;return go(initial,a.n+a.m);}
};
U hexword(std::istream &in){std::string s;assert(in>>s);size_t n=0;auto x=std::stoull(s,&n,16);assert(n==s.size());return x;}
std::vector<Mat> load(const char*path){std::ifstream in(path);int count;assert(in>>count);std::vector<Mat> out;for(int i=0;i<count;i++){int n,m,k;assert(in>>n>>m>>k);assert(n>0&&n<=63&&m>0&&m<=63&&k>0&&k<=12);std::vector<U> rows(n);for(U &r:rows){r=hexword(in);assert(r&&!(r&~full(m)));}Mat a(n,m,rows);auto todo=rows;for(int j=0;j<k;j++){U r=hexword(in),c=hexword(in);assert(r&&c&&!(r&~full(n))&&!(c&~full(m)));for(U v=r;v;v&=v-1){auto &q=todo[first(v)];assert((q&c)==c);q^=c;}}for(U r:todo)assert(!r);out.push_back(a);out.push_back(a.trans());}std::string s;assert(!(in>>s));return out;}
int main(int argc,char**argv){assert(argc==2);auto cat=load(argv[1]);uint64_t ncheck=0,unmatched=0;std::vector<uint64_t> matches(cat.size());int n,m;while(std::cin>>n>>m){auto basis=hexword(std::cin),ar=hexword(std::cin),ac=hexword(std::cin);(void)basis;(void)ar;(void)ac;std::vector<U> rows(n);for(auto &u:rows)u=hexword(std::cin);Mat a(n,m,rows);bool ok=false;
 // Exact shapes first, then proper embeddings.
 for(int mode=0;mode<2&&!ok;mode++)for(size_t j=0;j<cat.size();j++){auto &b=cat[j];if(mode==0&&(a.n!=b.n||a.m!=b.m))continue;if(mode==1&&(a.n==b.n&&a.m==b.m))continue;if(Match(a,b).run()){matches[j]++;ok=true;break;}}
 ncheck++;if(!ok){unmatched++;std::cout<<n<<' '<<m<<' '<<std::hex<<basis<<' '<<ar<<' '<<ac;for(auto u:rows)std::cout<<' '<<u;std::cout<<std::dec<<'\n';}
 }
 assert(std::cin.eof());std::cerr<<"CHECKED "<<ncheck<<" UNMATCHED "<<unmatched<<"\n";for(size_t j=0;j<cat.size();j++)if(matches[j])std::cerr<<"WITNESS "<<j/2+1<<" transpose "<<j%2<<" count "<<matches[j]<<"\n";return unmatched?1:0;}
