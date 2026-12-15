#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Poly=vector<int>;
struct Field {
  int p; vector<int> inv;
  Field(int q):p(q),inv(q){inv[1]=1;for(int i=2;i<p;i++) inv[i]=p-(int)((int64_t)(p/i)*inv[p%i]%p);}
  int mul(int a,int b)const{return (int)((int64_t)a*b%p);}
  int sub(int a,int b)const{int t=a-b;return t<0?t+p:t;}
  void trim(Poly &a)const{while(!a.empty()&&!a.back())a.pop_back();}
  Poly diff(const Poly&a,const Poly&b)const{Poly c(max(a.size(),b.size()));for(size_t i=0;i<c.size();i++)c[i]=sub(i<a.size()?a[i]:0,i<b.size()?b[i]:0);trim(c);return c;}
  Poly remainder(Poly a,const Poly&b)const{assert(!b.empty());const int z=inv[b.back()];while(a.size()>=b.size()){int k=a.size()-b.size(),v=mul(a.back(),z);a.pop_back();if(v)for(size_t j=0;j+1<b.size();j++)a[j+k]=sub(a[j+k],mul(v,b[j]));trim(a);}return a;}
  int gcddeg(Poly a,Poly b)const{if(a.size()<b.size())swap(a,b);while(!b.empty()){if(b.size()==1)return 0;Poly c=remainder(move(a),b);a=move(b);b=move(c);}return (int)a.size()-1;}
  vector<Poly> build(int d)const{
    // g_m(z)=sum_j binom(m,j)/binom(d-1,j) z^j; direct coefficient recurrence.
    vector<Poly> gs(d);
    for(int m=0;m<d;m++) {gs[m].resize(m+1);gs[m][0]=1;for(int j=1;j<=m;j++)gs[m][j]=mul(mul(gs[m][j-1],m-j+1),inv[d-j]);}
    return gs;
  }
  Poly strippedDiff(const Poly&a,const Poly&b)const {Poly h=diff(a,b);assert(!h.empty()&&h[0]==0);h.erase(h.begin());assert(!h.empty()&&h.back());return h;}
};
int main(int argc,char**argv){int maxd=argc>1?stoi(argv[1]):40;const array<int,4> primes={1009,1013,1019,1021};assert(maxd<primes[0]);vector<Field> fs;for(int p:primes)fs.emplace_back(p);uint64_t triples=0,pairs=0,residual=0;array<uint64_t,4> triple_pass{},pair_pass{};
 for(int d=3;d<=maxd;d++){
  vector<vector<Poly>> gs;for(auto&f:fs)gs.push_back(f.build(d));
  // rank-two nondegeneracy: pairwise coprimality of g_m at z !=0,1.
  for(int a=0;a<d;a++)for(int b=a+1;b<d;b++){
    ++pairs; bool ok=false;for(size_t i=0;i<fs.size();i++)if(fs[i].gcddeg(gs[i][a],gs[i][b])==0){++pair_pass[i];ok=true;break;}
    if(!ok){cerr<<"UNRESOLVED pair "<<d<<' '<<a<<' '<<b<<'\n';++residual;}
  }
  // rank-three degeneracy iff two nontrivial divided differences share a root.
  for(int a=0;a<d;a++){
    vector<vector<Poly>> ds(fs.size(),vector<Poly>(d));
    for(size_t i=0;i<fs.size();i++)for(int b=a+1;b<d;b++)ds[i][b]=fs[i].strippedDiff(gs[i][b],gs[i][a]);
    for(int b=a+1;b<d;b++)for(int c=b+1;c<d;c++){
      ++triples;bool ok=false;for(size_t i=0;i<fs.size();i++)if(fs[i].gcddeg(ds[i][b],ds[i][c])==0){++triple_pass[i];ok=true;break;}
      if(!ok){cerr<<"UNRESOLVED triple "<<d<<' '<<a<<' '<<b<<' '<<c<<'\n';++residual;}
    }
  }
  if(d%10==0||d==maxd)cerr<<"d="<<d<<" triples="<<triples<<" pairs="<<pairs<<" unresolved="<<residual<<'\n';
 }
 cout<<"maxd="<<maxd<<" pairs="<<pairs<<" triples="<<triples<<" residual="<<residual<<'\n';cout<<"pair pass by prime:";for(auto t:pair_pass)cout<<' '<<t;cout<<"\ntriple pass by prime:";for(auto t:triple_pass)cout<<' '<<t;cout<<'\n';return residual?1:0;
}
