// Independent F5 proof checker for the basis-row / zero-relation branch.
// A=(a,a,b,b), B=(U+p,U-p,V,V), C=(S+r,S-r,T+s,T-s).
// C mean/difference frame (S,T,r,s) is a basis. See companion proof.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Vec=array<int,4>; using Mat=array<Vec,4>; using Block=array<int,4>;
const int N=625, inv[5]={0,1,3,2,4};
int f(int x){x%=5;return x<0?x+5:x;}
Vec vadd(Vec a,Vec b,int k=1){for(int i=0;i<4;i++)a[i]=f(a[i]+k*b[i]);return a;}
int dot(Vec a,Vec b){int n=0;for(int i=0;i<4;i++)n+=a[i]*b[i];return n%5;}
Vec unit(int i){Vec x{};x[i]=1;return x;}
Vec dec(int n){Vec x{};for(int &v:x){v=n%5;n/=5;}return x;}
Vec eval(Mat m,Vec v){Vec w{};for(int i=0;i<4;i++)w[i]=dot(m[i],v);return w;}
struct Linear{
 array<array<int,5>,4> p{};int rank=0;bool ok=true;
 void insert(Vec v,int rhs=0){if(!ok)return;array<int,5>w{v[0],v[1],v[2],v[3],rhs};for(int i=0;i<4;i++)if(w[i]){int k=w[i];if(p[i][i]){for(int j=i;j<5;j++)w[j]=f(w[j]-k*p[i][j]);}else{int m=inv[k];for(int j=i;j<5;j++)w[j]=w[j]*m%5;p[i]=w;++rank;return;}}if(w[4])ok=false;}
};
Mat contraction(Block A,Block B,Vec x){
 // The only mixed entries between the two local blocks are T(S,S,T)=T(S,T,T)=1.
 Mat m{};auto put=[&](int i,int j,int v){m[i][j]=m[j][i]=f(v);};
 put(0,0,A[0]*x[0]+x[1]+A[1]*x[2]);put(0,1,x[0]+x[1]);
 put(0,2,A[1]*x[0]+A[2]*x[2]);put(1,1,x[0]+B[0]*x[1]+B[1]*x[3]);
 put(1,3,B[1]*x[1]+B[2]*x[3]);put(2,2,A[2]*x[0]+A[3]*x[2]);
 put(3,3,B[2]*x[1]+B[3]*x[3]);return m;
}
int main(int argc,char**argv){
 vector<Block> blocks;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){
  Block x{a,b,c,d},y{a,f(-b),c,f(-d)};if(x<=y&&(b||c||d))blocks.push_back(x);}
 assert(blocks.size()==320);int start=argc>1?stoi(argv[1]):0,end=argc>2?stoi(argv[2]):51360,id=0;
 assert(0<=start&&start<=end&&end<=51360);
 Vec S=unit(0),T=unit(1),r=unit(2),s=unit(3),zero{};Vec xs[N];bool allowed[N];
 array<Vec,4>C{vadd(S,r),vadd(S,r,-1),vadd(T,s),vadd(T,s,-1)};
 for(int i=0;i<N;i++){xs[i]=dec(i);allowed[i]=i!=0;for(auto v:C)if(vadd(xs[i],v)==zero)allowed[i]=false;}
 uint64_t nt=0,nr=0,na=0,nab=0,np=0,nmean=0,nmixed=0,nuv=0;
 for(size_t i=0;i<blocks.size();i++)for(size_t j=i;j<blocks.size();j++,id++){
  if(id<start||id>=end)continue;++nt;Block A=blocks[i],B=blocks[j];
  array<Mat,4> H;for(int k=0;k<4;k++)H[k]=contraction(A,B,unit(k));Linear rank;
  for(int x=0;x<4;x++)for(int y=x;y<4;y++){Vec v{};for(int k=0;k<4;k++)v[k]=H[k][x][y];rank.insert(v);}if(rank.rank!=4)continue;++nr;
  Vec aa[N];for(int x=0;x<N;x++)aa[x]=eval(contraction(A,B,xs[x]),xs[x]);
  Vec K0=vadd(eval(H[0],S),eval(H[2],r),-1),K1=vadd(eval(H[1],T),eval(H[3],s),-1),Lc=eval(H[0],T);
  array<vector<int>,25> orth0,orth1;
  for(int x=0;x<25;x++){Vec ar=eval(H[2],Vec{x%5,0,x/5,0}),as=eval(H[3],Vec{0,x%5,0,x/5});
   for(int y=0;y<25;y++){if(dot(ar,Vec{y%5,0,y/5,0})==0)orth0[x].push_back(y);if(dot(as,Vec{0,y%5,0,y/5})==0)orth1[x].push_back(y);}}
  for(int ai=1;ai<N;ai++)if(allowed[ai]){Vec a=xs[ai];if(!a[0]&&!a[1])continue;++na;
   Vec aS=eval(H[0],a),aT=eval(H[1],a),ar=eval(H[2],a),as=eval(H[3],a);
   Linear lp;lp.insert(ar);lp.insert(as);lp.insert(aS);lp.insert(Lc);lp.insert(vadd(aa[ai],K1,-1));if(lp.rank==4)continue;
   for(int x:orth0[a[0]+5*a[2]])for(int y:orth1[a[1]+5*a[3]]){int bi=x%5+5*(y%5)+25*(x/5)+125*(y/5);if(!allowed[bi]||bi==ai)continue;Vec b=xs[bi];
    if(dot(aa[ai],b)!=1||dot(aa[bi],a)!=1)continue;++nab;
    Vec bS=eval(H[0],b),bT=eval(H[1],b),br=eval(H[2],b),bs=eval(H[3],b),P=eval(contraction(A,B,a),b);
    assert(dot(P,r)==0&&dot(P,s)==0&&dot(P,a)==1&&dot(P,b)==1);
    Linear p=lp;p.insert(br);p.insert(bs);p.insert(bT);p.insert(P);p.insert(vadd(aa[bi],K0,-1));if(p.rank==4)continue;++np;
    Linear u,v;auto put=[&](Vec w,int rhsu,int rhsv){u.insert(w,rhsu);v.insert(w,rhsv);};put(aS,1,0);put(aT,0,1);put(bS,0,1);put(bT,1,0);
    if(!u.ok||!v.ok)continue;++nmean;u.insert(ar);u.insert(bs);v.insert(as);v.insert(br);if(!u.ok||!v.ok)continue;++nmixed;
    u.insert(vadd(aa[ai],K1),1);u.insert(vadd(aa[bi],K0),1);v.insert(vadd(aa[ai],K0),1);v.insert(vadd(aa[bi],K1),1);if(!u.ok||!v.ok)continue;++nuv;
    cerr<<"compatible tensor "<<i<<","<<j<<" A "<<ai<<","<<bi<<"\n";
   }
  }
 }
 assert(id==51360&&nt==uint64_t(end-start));
 cout<<"range "<<start<<":"<<end<<" tensors "<<nt<<" rank4 "<<nr<<" a "<<na<<" ab "<<nab<<" p "<<np<<" means "<<nmean<<" mixed "<<nmixed<<" compatible "<<nuv<<"\n";
 return nuv?1:0;
}
