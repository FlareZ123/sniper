/* Exact small-field audit of the analytic torus-power classification.
   g++ -O3 -std=c++17 -fopenmp -DPRIME=7 torus_rational25.cpp -o torus_rat
   ./torus_rat [maximum exponent, default 30]
   The coefficient matrix in the two conjugate bases is formed literally;
   no classification is assumed in the determinant-kernel check. Reuse
   each equality partition of the sixteen subset sums once. */
#define main triple_holes_unused_main
#include "triple_holes.cpp"
#undef main
using V16=array<int,16>;
struct Result{int rank;bool good;};
Result check(const V16& part){
 int w=q, wb=E.bar[w], id=E.iv[E.sub(w,wb)];assert(id);
 int coeff[2][2]={{E.m[w][id],E.m[E.neg[wb]][id]},{E.neg[id],id}};
 int n=*max_element(part.begin(),part.end())+1;
 vector<V16> rows(2*n);
 for(int s=0;s<16;s++){
  vector<int> v(n);
  for(int t=0;t<16;t++){
   int z=1;for(int i=0;i<4;i++)z=E.m[z][coeff[(s>>i)&1][(t>>i)&1]];
   v[part[t]]=E.a[v[part[t]]][z];
  }
  for(int j=0;j<n;j++){rows[2*j][s]=v[j]%q;rows[2*j+1][s]=v[j]/q;}
 }
 int r=0;vector<int> piv;
 for(int j=0;j<16;j++){
  int k=r;while(k<(int)rows.size()&&!rows[k][j])k++;
  if(k==(int)rows.size())continue;
  swap(rows[r],rows[k]);int d=F.iv[rows[r][j]];
  for(auto&x:rows[r])x=F.m[d][x];
  for(int i=0;i<(int)rows.size();i++)if(i!=r&&rows[i][j]){
   int v=rows[i][j];for(int c=j;c<16;c++)rows[i][c]=F.sub(rows[i][c],F.m[v][rows[r][c]]);
  }
  piv.push_back(j);r++;
 }
 assert(r==n);vector<V16> basis;
 for(int j=0;j<16;j++)if(find(piv.begin(),piv.end(),j)==piv.end()){
  V16 v{};v[j]=1;for(int i=0;i<r;i++)v[piv[i]]=F.n[rows[i][j]];basis.push_back(v);
 }
 vector<V16>S(1);for(auto&v:basis){
  for(auto&z:S){FG::Mat T{};for(int i=0;i<16;i++)T[i%4][i/4]=F.a[z[i]][v[i]];
   if(FG::real(T))return {r,false};}
  int m=S.size();S.resize(q*m);for(int c=1;c<q;c++)for(int i=0;i<m;i++)for(int j=0;j<16;j++)S[c*m+i][j]=F.a[S[i][j]][F.m[c][v[j]]];
 }
 return {r,true};
}
int main(int argc,char**argv){int L=argc>1?atoi(argv[1]):30;assert(L>=4);map<V16,Result> cache;int all=0,bad=0;map<int,int> ranks,goodranks;for(int b=2;b<=L;b++)for(int c=b+1;c<=L;c++)for(int d=c+1;d<=L;d++){
 int e[4]={1,b,c,d};V16 part{};map<int,int> ids;for(int t=0;t<16;t++){
  int s=0;for(int i=0;i<4;i++)if(t>>i&1)s+=e[i];int n=ids.size();part[t]=ids.emplace(s,n).first->second;
 }
 int tr=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)tr+=e[i]+e[j]==e[k];
 if(!cache.count(part))cache[part]=check(part);auto v=cache[part];assert(v.rank==(int)ids.size());assert(v.good==(tr<=1));assert(v.good==(v.rank>=13));all++;bad+=!v.good;ranks[v.rank]++;goodranks[v.rank]+=v.good;
 }assert(bad==L-3+(L-1)/2-1);cout<<"q="<<q<<" tuples="<<all<<" partitions="<<cache.size()<<" bad="<<bad<<" good="<<all-bad<<" rank:total/good ";for(auto[r,n]:ranks)cout<<r<<":"<<n<<"/"<<goodranks[r]<<" ";cout<<"PASS\n";}
