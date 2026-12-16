// Exact F5 contraction-system search for one double row and a rank-three row.
// A=(a,a,b,b), B=(e0+e2,e0-e2,e1+v1,e1-v1).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using Vec=array<int,4>;
using Row=array<Vec,4>;
using Rel=array<int,3>;
int inv[5]={0,1,3,2,4};
int addm(int a,int b){return (a+b)%5;}
int mod(int x){int r=x%5;return r<0?r+5:r;}
Vec basis(int i){Vec a{};a[i]=1;return a;}
Vec sum(Vec a,const Vec&b,int k=1){for(int i=0;i<4;i++)a[i]=mod(a[i]+k*b[i]);return a;}
Vec scale(Vec a,int s){for(int &x:a)x=mod(s*x);return a;}
Vec decode(int c){Vec a{};for(int &x:a){x=c%5;c/=5;}return a;}
int encode(Vec a){int r=0;for(int i=3;i>=0;i--)r=5*r+a[i];return r;}
bool proportional(Vec a,Vec b){for(int s=1;s<5;s++)if(scale(a,s)==b)return true;return false;}
int pidx[4][4],tidx[4][4][4];
vector<array<int,2>> pairs_;vector<array<int,3>> triples_;
void init(int d){pairs_.clear();triples_.clear();for(int i=0;i<d;i++)for(int j=i;j<d;j++){pidx[i][j]=pidx[j][i]=pairs_.size();pairs_.push_back({i,j});}for(int i=0;i<d;i++)for(int j=i;j<d;j++)for(int k=j;k<d;k++){int id=triples_.size();array<int,3> t={i,j,k};triples_.push_back(t);do{tidx[t[0]][t[1]][t[2]]=id;}while(next_permutation(t.begin(),t.end()));}}
using EQ=vector<uint8_t>;
struct Linear {
 int n; vector<EQ> pivot; int r=0; bool good=true;
 explicit Linear(int n):n(n),pivot(n){}
 bool add(EQ row){assert(row.size()==size_t(n+1));if(!good)return false;for(int i=0;i<n;i++)if(row[i]){int k=row[i];if(pivot[i].empty()){
    int sc=inv[k];for(int j=i;j<=n;j++)row[j]=(row[j]*sc)%5;pivot[i]=move(row);++r;return true;
  }else{for(int j=i;j<=n;j++)row[j]=(row[j]+5-k*pivot[i][j]%5)%5;}}
  if(row[n])good=false;return good;}
 int nullity()const{return n-r;}
 vector<int> solve(const vector<int>&free)const{assert(good);vector<int>x(n);int f=free.size();for(int i=n-1;i>=0;i--){if(pivot[i].empty()){assert(f);x[i]=free[--f];}else{int s=pivot[i][n];for(int j=i+1;j<n;j++)s-=pivot[i][j]*x[j];x[i]=mod(s);}}assert(f==0);return x;}
 template<class F> void enumerate(F&& f)const{assert(good);vector<int>a(nullity());while(true){f(solve(a));int k=0;while(k<(int)a.size()&&++a[k]==5){a[k]=0;k++;}if(k==(int)a.size())break;}}
};
void pc(EQ&r,int off,const Vec&a,const Vec&b,int d,int m=1){for(int i=0;i<d;i++)for(int j=i;j<d;j++){int x=a[i]*b[j]+(i==j?0:a[j]*b[i]);int ix=off+pidx[i][j];r[ix]=mod(r[ix]+m*x);}}
void tc(EQ&r,int off,const Vec&a,const Vec&b,const Vec&c,int d,int m=1){for(int i=0;i<d;i++)if(a[i])for(int j=0;j<d;j++)if(b[j])for(int k=0;k<d;k++)if(c[k]){int ix=off+tidx[i][j][k];r[ix]=mod(r[ix]+m*a[i]*b[j]*c[k]);}}
int bbit(int d,int i){return i!=0&&i!=d;}
pair<int,int> pairid(int d,int s){for(int i=0;i<4;i++)if(bbit(d,i)==s)return {i,i^d};assert(false);return{};}
Linear zsystem(const Row&A,const Row&B,int d){int np=pairs_.size(),n=4*np;Linear L(n);
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){EQ r(n+1);r[n]=1;pc(r,(i^j)*np,A[i],B[j],d);if(!L.add(move(r)))return L;}
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){EQ r(n+1);r[n]=2;for(int s=0;s<4;s++)pc(r,(k^s)*np,A[s],B[j^s],d);if(!L.add(move(r)))return L;}
 for(int dl=1;dl<4;dl++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[i,j]=pairid(dl,s);auto[ii,jj]=pairid(dl,1^s^bbit(dl,k));EQ r(n+1);r[n]=1;pc(r,k*np,A[i],A[j],d);pc(r,(k^dl)*np,B[ii],B[jj],d);if(!L.add(move(r)))return L;}
 return L;
}
Rel norm(Rel v){vector<Rel> can;auto add=[&](Rel t){for(int s:{1,4})for(int r:{1,4})can.push_back({mod(s*t[0]),mod(s*t[1]),mod(r*t[2])});};add(v);if(v[2]){int k=inv[v[2]];add({mod(-v[1]*k),mod(-v[0]*k),k});}return *min_element(can.begin(),can.end());}
Row brow(Rel v){Vec w={v[0],v[1],v[2],0};return {sum(basis(0),basis(2)),sum(basis(0),basis(2),-1),sum(basis(1),w),sum(basis(1),w,-1)};}
bool validrow(const Row&B){for(auto x:B)if(encode(x)==0)return false;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(B[i]!=B[j]&&proportional(B[i],B[j]))return false;return true;}
vector<Rel> rels(){vector<Rel>r;for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++){Rel v={x,y,z};if(v!=norm(v)||(!z&&y)||!validrow(brow(v)))continue;r.push_back(v);}return r;}
bool noopp(const Row&A,const Row&B){for(auto a:A)for(auto b:B)if(scale(a,4)==b)return false;return true;}
uint64_t pow5(int n){uint64_t s=1;while(n--)s*=5;return s;}
#include "extend103.inc"
#include "relzero103.inc"
int main(int argc,char**argv){string mode=argc>1?argv[1]:"census";int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):17;
 int bstart=argc>4?stoi(argv[4]):1,bend=argc>5?stoi(argv[5]):625;
 auto rel=rels();assert(rel.size()==17);
 for(int d:{3,4}){if(mode=="extend"&&d==3)continue;init(d);uint64_t tested=0,consistent=0,space=0;map<int,uint64_t>hist;for(int ri=start;ri<min(end,(int)rel.size());ri++){const auto v=rel[ri];Row B=brow(v);if(mode=="extend" && mod(v[0]+v[1])!=0)continue;Stats st;uint64_t dt=0,dp=0,repeats=0;uint64_t rt=0,rc=0,rs=0;map<int,uint64_t>rh;
 for(int ai=(d==4?125:1);ai<(d==4?126:125);ai++)for(int bi=(d==4?bstart:ai+1);bi<(d==4?bend:125);bi++){
  Vec a=decode(ai),b=decode(bi);if(proportional(a,b))continue;Row A={a,a,b,b};if(!noopp(A,B))continue;
  ++rt;Linear L=zsystem(A,B,d);if(!L.good)continue;++rc;rh[L.nullity()]++;rs+=pow5(L.nullity());if(mode=="diffstats"&&d==4){auto D=projectdiff(meansdiff(L));if(L.nullity()>=8)cout<<"b="<<bi<<" all="<<L.nullity()<<" diff="<<D.nullity()<<" means="<<L.nullity()-D.nullity()<<endl;}
 if(mode=="extend"){Linear TB=tbase(A,B);if(TB.good){if(ri==0)relzero(A,B,TB,L,st,dt,dp,repeats);else L.enumerate([&](const vector<int>&z){extend(A,B,TB,z,st,false);});}}
 }
 tested+=rt;consistent+=rc;space+=rs;for(auto[k,n]:rh)hist[k]+=n;
 cout<<"d="<<d<<" rel="<<ri<<" ("<<v[0]<<","<<v[1]<<","<<v[2]<<") "<<rt<<" "<<rc<<" "<<rs<<" nullity";for(auto[k,n]:rh)cout<<" "<<k<<":"<<n;if(mode=="extend"){st.print();if(ri==0)cout<<" diff_test="<<dt<<" diff_pass="<<dp<<" repeated="<<repeats;}cout<<endl;
 }
 cout<<"TOTAL d="<<d<<" tested="<<tested<<" consistent="<<consistent<<" contraction systems="<<space<<" hist";for(auto[k,n]:hist)cout<<" "<<k<<":"<<n;cout<<endl;
 }
}
