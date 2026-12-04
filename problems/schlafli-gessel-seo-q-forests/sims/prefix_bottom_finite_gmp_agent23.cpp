// Exact finite exceptions for fixed-deficit minors; compile with g++ -O3 -std=c++17 ... -lgmpxx -lgmp.
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint64_t;
mpz_class binom(unsigned long n,unsigned long k){mpz_class z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
void reduce(mpz_class& v,unsigned long bits){mpz_fdiv_r_2exp(v.get_mpz_t(),v.get_mpz_t(),bits);}
mpz_class powmod(const mpz_class& q,unsigned long e,const mpz_class& mod){mpz_class v;mpz_powm_ui(v.get_mpz_t(),q.get_mpz_t(),e,mod.get_mpz_t());return v;}
vector<vector<mpz_class>> gauss(int n,const mpz_class& q,unsigned long bits,const mpz_class& mod){
 vector<mpz_class> powers(n+1);powers[0]=1;for(int i=1;i<=n;i++){powers[i]=powers[i-1]*q;reduce(powers[i],bits);}
 vector<vector<mpz_class>> g(n+1);g[0]={1};
 for(int i=1;i<=n;i++){g[i].resize(i+1);g[i][0]=g[i][i]=1;for(int j=1;j<i;j++){g[i][j]=g[i-1][j-1]+powers[j]*g[i-1][j];reduce(g[i][j],bits);}}return g;
}
void enumerate_cols(int n,int depth,int need,int pos,Key key,const vector<int>& hs,vector<int>& js,const vector<mpz_class>& row,const unordered_map<Key,mpz_class>& prev,unordered_map<Key,mpz_class>& next,unsigned long bits,const mpz_class& high,bool last,unsigned long long& count){
 if(depth==need){mpz_class val=0;for(int k=0;k<need;k++){auto it=prev.find(key^(Key(1)<<js[k]));if(it==prev.end()||row[js[k]]==0)continue; if((need-1-k)%2)mpz_submul(val.get_mpz_t(),it->second.get_mpz_t(),row[js[k]].get_mpz_t());else mpz_addmul(val.get_mpz_t(),it->second.get_mpz_t(),row[js[k]].get_mpz_t());}reduce(val,bits);if(last){mpz_class v;mpz_and(v.get_mpz_t(),val.get_mpz_t(),high.get_mpz_t());if(v!=0){cerr<<"NEGATIVE n="<<n<<" columns ";for(int j:js)cerr<<j+1<<" ";cerr<<endl;exit(1);}count++;}else next.emplace(key,std::move(val));return;}
 for(int j=pos;j<min(n-(need-depth-1),hs[depth]);j++){js.push_back(j);enumerate_cols(n,depth+1,need,j+1,key|(Key(1)<<j),hs,js,row,prev,next,bits,high,last,count);js.pop_back();}
}
int main(int argc,char**argv){
 if(argc<4){cerr<<"usage: packed_finite deficits K N [start] [star]\n";return 2;}vector<int> ts;stringstream ss(argv[1]);string tok;while(getline(ss,tok,','))ts.push_back(stoi(tok));int m=ts.size(),t=ts[0],K=stoi(argv[2]),N=stoi(argv[3]),start=argc>=5?stoi(argv[4]):t+1;bool star=argc>=6&&string(argv[5])=="star";
 if(N>64){cerr<<"64-bit column mask limit\n";return 2;}
 unsigned long long total=0,bands=0;
 for(int n=start;n<N;n++){
  vector<int> hs;for(int x:ts)hs.push_back(n-x);int cut=n<2*t+1?m*n*n:K-1,D=m*n*n;
  mpz_class M=0;for(int h:hs)for(int j=1;j<=h;j++){mpz_class v=binom(h-1,j-1)*binom(n+j,h+j);if(v>M)M=v;}
  mpz_class bound;mpz_pow_ui(bound.get_mpz_t(),M.get_mpz_t(),m);for(int i=2;i<=m;i++)bound*=i;bound*=binom(D,min(cut,D/2));unsigned long w=mpz_sizeinbase(bound.get_mpz_t(),2)+2,bits=w*(cut+1);mpz_class mod=mpz_class(1)<<bits,q=(mpz_class(1)<<w)+1,high=0;for(int i=0;i<=cut;i++)mpz_setbit(high.get_mpz_t(),w*i+w-1);
  mpz_class q2=q*q;reduce(q2,bits);auto g=gauss(2*n,q,bits,mod),g2=gauss(2*n,q2,bits,mod);
  unordered_map<Key,mpz_class> prev;prev[0]=1;unsigned long long count=0;
  for(int i=0;i<m;i++){
   int h=hs[i],d=n-h;vector<mpz_class> row(n);for(int j=1;j<=h;j++){
    mpz_class S=0;for(int e=0;e<=d;e++){mpz_class v=g[j+e][e]*powmod(q,(j+1)*(d-e),mod);reduce(v,bits);v*=g[n-1-e][j-1];reduce(v,bits);v*=g2[n-e-j][d-e];reduce(v,bits);S+=v;reduce(S,bits);}row[j-1]=powmod(q,h*h-j*(h-j)-(star?j*(j+1)/2:0),mod)*S;reduce(row[j-1],bits);
   }
   unordered_map<Key,mpz_class> next;vector<int> js;enumerate_cols(n,0,i+1,0,0,hs,js,row,prev,next,bits,high,i+1==m,count);prev=std::move(next);
  }
  total+=count;bands+=count*(cut+1ULL);
 }
 cout<<"PASS "<<total<<" "<<bands<<endl;
}
