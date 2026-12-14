#define main swap_main
#include "swap104.cpp"
#undef main
// Independent scalar F5 reconstruction from literal absent-type binary masks.
using V=vector<int>;
struct Mat {int n;vector<V> p;int r=0;Mat(int n):n(n),p(n){}bool ins(V a){assert((int)a.size()==n+1);for(int i=0;i<n;i++)if(a[i]){if(p[i].empty()){int k=a[i]==2?3:a[i]==3?2:a[i];for(int j=i;j<=n;j++)a[j]=a[j]*k%5;p[i]=move(a);r++;return true;}int k=a[i];for(int j=i;j<=n;j++)a[j]=(a[j]+5-k*p[i][j]%5)%5;}return a[n]==0;}V solution(int free=-1)const{V x(n);if(free>=0)x[free]=1;for(int i=n-1;i>=0;i--)if(!p[i].empty()){int v=free<0?p[i][n]:0;for(int j=i+1;j<n;j++)v=(v+5-p[i][j]*x[j]%5)%5;x[i]=v;}return x;}};
vector<array<int,4>> mons;int indexM[625];int ev[625][35];int quad[10],up[10][4],coef[10][4];vector<int> masks;
void initPoly(){fill(indexM,indexM+625,-1);for(int a=0;a<=3;a++)for(int b=0;b<=3-a;b++)for(int c=0;c<=3-a-b;c++)for(int d=0;d<=3-a-b-c;d++){array<int,4> e={a,b,c,d};indexM[encode(e)]=mons.size();mons.push_back(e);}assert(mons.size()==35);int q=0;for(int i=0;i<35;i++)if(accumulate(mons[i].begin(),mons[i].end(),0)==2){quad[q]=i;for(int j=0;j<4;j++){auto e=mons[i];coef[q][j]=++e[j];up[q][j]=indexM[encode(e)];assert(up[q][j]>=0);}q++;}assert(q==10);for(int x=0;x<625;x++){auto a=dec(x);for(int i=0;i<35;i++){int v=1;for(int j=0;j<4;j++)for(int k=0;k<mons[i][j];k++)v=v*a[j]%5;ev[x][i]=v;}}for(int m=0;m<4096;m++){int b=0;for(int i=0;i<12;i++)if(m>>i&1)b^=i+4;if(!b)masks.push_back(m);}assert(masks.size()==256);}
int eval(const V&q,int c){int v=0;for(int i=0;i<35;i++)v+=q[i]*ev[c][i];return v%5;}
int qcoeff(const V&q,int l,const array<int,4>&c){int v=q[quad[l]];for(int j=0;j<4;j++)v+=coef[l][j]*c[j]*q[up[l][j]];return v%5;}
vector<int> domain(const Row& row,int g,int&rankOut){Mat M(35);int U=0;for(int j=0;j<12;j++)if(j!=g)U=A[U][row.y[j]];int n=0;for(int m:masks){if(m>>g&1)continue;int p=0;for(int j=0;j<12;j++)if(m>>j&1)p=A[p][row.y[j]];p=S[p][4];V a(ev[p],ev[p]+35);a.push_back(m==0);if(!M.ins(a))throw runtime_error("invalid base tuple");n++;}assert(n==128);rankOut=M.r;auto q0=M.solution();vector<V> null;for(int i=0;i<35;i++)if(M.p[i].empty())null.push_back(M.solution(i));int d=null.size();vector<int> out;
 for(int z=0;z<625;z++){int c=S[A[U][z]][2]; // -(U+z)/2 = 2(U+z) in F5
  auto cc=dec(c);Mat C(d);bool ok=true;
  for(int l=0;l<10;l++){V a(d+1);for(int j=0;j<d;j++)a[j]=qcoeff(null[j],l,cc);a[d]=(5-qcoeff(q0,l,cc))%5;if(!C.ins(move(a))){ok=false;break;}}
  if(!ok){continue;} V a(d+1);for(int j=0;j<d;j++)a[j]=eval(null[j],c);a[d]=(5-eval(q0,c))%5;if(C.ins(move(a)))out.push_back(z);
 }return out;
}
int main(int argc,char**argv){init();initPoly();auto rows=read("raw77/direct-domains77.txt",0);for(auto f:{pair{"rawone/case-01/direct-domains.out",1},pair{"rawzero/case-01/direct-domains.out",2}}){auto v=read(f.first,f.second);rows.insert(rows.end(),v.begin(),v.end());}int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):rows.size();map<int,long long> ranks,sizes;long long total=0;for(int i=lo;i<hi;i++){auto&r=rows[i];for(int j=0;j<12;j++){int rank;auto d=domain(r,j,rank);auto expect=r.d[j];sort(expect.begin(),expect.end());if(d!=expect){cerr<<"mismatch "<<i<<" "<<j<<" "<<d.size()<<" "<<expect.size()<<"\n";return 1;}ranks[rank]++;sizes[d.size()]++;total+=d.size();}if(i%50==0)cerr<<"done "<<i<<"\n";}cout<<"PASS "<<lo<<" "<<hi<<" domains "<<12*(hi-lo)<<" values "<<total<<"\nranks";for(auto[k,v]:ranks)cout<<" "<<k<<":"<<v;cout<<"\nsizes";for(auto[k,v]:sizes)cout<<" "<<k<<":"<<v;cout<<"\n";}
