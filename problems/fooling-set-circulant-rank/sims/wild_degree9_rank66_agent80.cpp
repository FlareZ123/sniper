// Exclude rank 66 at order 243 over K3. Reuses the exact rank
// and per-class high-elimination lemmas from the preceding certificate.
#include <set>
#define main previous_main
#include "wild_degree9_rank243_lower_agent80.cpp"
#undef main
using Aff=array<uint64_t,3>;using Small=vector<Aff>;
int pivot(const Aff&a,int d){for(int i=0;i<=d;++i)if(a[i])return i;return d+1;}
void insert(Small&A,Aff v,int d){for(auto&a:A){int k=pivot(a,d);uint64_t t=v[k];if(t)for(int j=k;j<=d;++j)v[j]=(P+v[j]-t*a[j]%P)%P;}int k=pivot(v,d);if(k>d)return;uint64_t t=powmod(v[k],P-2);for(int j=k;j<=d;++j)v[j]=v[j]*t%P;for(auto&a:A){t=a[k];if(t)for(int j=k;j<=d;++j)a[j]=(P+a[j]-t*v[j]%P)%P;}A.push_back(v);sort(A.begin(),A.end(),[&](auto&a,auto&b){return pivot(a,d)<pivot(b,d);});}
using AffTriple=array<Aff,3>;
bool addConstraints(Small&A,const vector<Triple>&E,const AffTriple&v,int d){for(auto a:E){Aff t{};for(int k=0;k<3;++k)for(int j=0;j<=d;++j)t[j]=(t[j]+a[k]*v[k][j]%P)%P;insert(A,t,d);if((int)A.size()==d+1)return false;}return true;}
map<Vec,vector<Vec>> lifts6;
long long tested=0,survive=0;
map<vector<uint64_t>,bool> crossCache;
bool crossAffine(const Vec&J,const Vec&L,const vector<Aff>&C,int d){
 // C are affine Fourier coefficients of the actual order-27 lower vector;
 // coordinate d is constant. Relax high coupling between the three classes.
 vector<uint64_t>key;for(int j:J)key.push_back(j);key.push_back(99);for(int j:L)key.push_back(j);key.push_back(99+d);for(auto a:C)for(int j=0;j<=d;++j)key.push_back(a[j]);auto it=crossCache.find(key);if(it!=crossCache.end())return it->second;
 auto&E=constraints(J);set<Small> global;global.insert(Small{});
 for(int h=0;h<3;++h){AffTriple A{},B{};for(int t=0;t<3;++t){int x=1+3*h+9*t;for(int k=0;k<(int)L.size();++k)for(int j=0;j<=d;++j){A[t][j]=(A[t][j]+C[k][j]*z[x*L[k]%N]%P)%P;B[t][j]=(B[t][j]+C[k][j]*z[(N-x*L[k]%N)%N]%P)%P;}}
  if(d==0){Triple aa{},bb{};for(int t=0;t<3;++t){aa[t]=A[t][0];bb[t]=B[t][0];}if(!disjoint(E,aa,bb))return crossCache[key]=false;continue;}
  set<Small> local;for(int m=0;m<512;++m){Small a;if(addConstraints(a,E[m],A,d)&&addConstraints(a,E[511^m],B,d))local.insert(a);}if(local.empty())return crossCache[key]=false;
  set<Small> next;for(auto a:global)for(auto&b:local){Small c=a;for(auto&v:b){insert(c,v,d);if((int)c.size()==d+1)break;}if((int)c.size()<=d)next.insert(c);}global=move(next);if(global.empty())return crossCache[key]=false;
 }
 return crossCache[key]=true;
}
void cross6(const Vec&S,const Basis&a,const Vec&Z){int r=S.size();assert(r>=12&&r<=14);int d0=r-a.rank;assert(d0<=2);assert(exactRank(S,Z)==a.rank);Vec J,Pr;vector<int>free;for(int k=0;k<r;++k){if(!a.used[k])free.push_back(k);if(S[k]%3)J.push_back(S[k]%9);else Pr.push_back(S[k]/3);}sort(J.begin(),J.end());J.erase(unique(J.begin(),J.end()),J.end());assert(J.size()==4);assert((int)free.size()==d0);vector<Aff>C(r);for(int k=0;k<d0;++k)C[free[k]][k]=1;for(int k=r-1;k>=0;--k)if(a.used[k]){C[k][d0]=a.b[k][r];for(int j=k+1;j<r;++j)for(int h=0;h<=d0;++h)C[k][h]=(P+C[k][h]-a.b[k][j]*C[j][h]%P)%P;uint64_t t=powmod(a.b[k][k],P-2);for(int h=0;h<=d0;++h)C[k][h]=C[k][h]*t%P;}
 for(auto&L:lifts6[Pr]){int d=d0+6-Pr.size();assert(d<=2);vector<Aff>D(6);int freeidx=d0;for(int k=0;k<r;++k)if(S[k]%3==0){int j=S[k]/3;vector<int>ls;for(int i=0;i<6;++i)if(L[i]%9==j)ls.push_back(i);assert(!ls.empty());int i=ls[0];for(int h=0;h<d0;++h)D[i][h]=C[k][h];D[i][d]=C[k][d0];for(int t=1;t<(int)ls.size();++t){D[ls[t]][freeidx]=1;D[i][freeidx]=P-1;++freeidx;}}assert(freeidx==d);++tested;assert(!crossAffine(J,L,D,d));}
}
void dfs66(const Vec&S,Vec&Z,int k,Basis a){int r=S.size();if(a.rank==r+1)return;if(k==(int)unitreps.size()){++leaves;if(a.used[r]){assert(exactRank(S,Z)<a.rank);return;}++consistent;cross6(S,a,Z);return;}for(int t:{unitreps[k],N-unitreps[k]}){Z.push_back(t);dfs66(S,Z,k+1,add(a,row(S,t),r+1));Z.pop_back();}}
void check66(int lo,int hi){for(int mask=lo;mask<hi;++mask)for(int b=0;b<2;++b){int r=2*__builtin_popcount((unsigned)mask)+b;if(r<6||r>14)continue;Vec S;array<bool,9> proj{};if(b){S.push_back(0);proj[0]=true;}int top=0;for(int i=1;i<=13;++i)if(mask>>(i-1)&1){S.push_back(i);S.push_back(N-i);proj[i%9]=proj[(N-i)%9]=true;if(i%3)++top;}if(top!=4)continue;Vec js0;for(int x:S)if(x%3)js0.push_back(x);sort(js0.begin(),js0.end());if(js0!=canonical(js0))continue;int prim=0;for(int i=1;i<9;++i)if(i%3&&proj[i])++prim;if(!(prim==6||(prim>=4&&proj[3]&&proj[6])))continue;++supports;sort(S.begin(),S.end());for(int j:{1,2,4})for(int s:{3,6})for(int side:{1,2}){Vec Z={0,9,18};Basis a;uint64_t y[3]={(P-cosine(j*(s-1)))%P,(P+1)/2,(P-cosine(2*j))%P};for(int k=0;k<3;++k)a=add(a,row(S,Z[k],y[k]),r+1);for(int i=side;i<9;i+=3){Z.push_back(3*i);a=add(a,row(S,3*i),r+1);}dfs66(S,Z,0,a);}}}
int main(int argc,char**argv){for(uint64_t d=2;d*d<=Q;++d)assert(Q%d);for(uint64_t d=2;d*d<=Q2;++d)assert(Q2%d);z[0]=w[0]=w2[0]=1;for(int i=1;i<N;++i){z[i]=z[i-1]*rootQ%P;w[i]=w[i-1]*rootQ%Q;w2[i]=w2[i-1]*rootQ2%Q2;}assert(z[26]*rootQ%P==1&&z[9]!=1&&w[26]*rootQ%Q==1&&w[9]!=1&&w2[26]*rootQ2%Q2==1&&w2[9]!=1);for(int i=1;i<=13;++i)if(i%3)unitreps.push_back(i);for(int i=1;i<=13;++i)for(int j=i+1;j<=13;++j)for(int k=j+1;k<=13;++k){Vec L={i,j,k,N-i,N-j,N-k};sort(L.begin(),L.end());Vec pr;for(int x:L)pr.push_back(x%9);sort(pr.begin(),pr.end());pr.erase(unique(pr.begin(),pr.end()),pr.end());if(pr.size()>=4)lifts6[pr].push_back(L);}int lo=0,hi=8192;if(argc>1)lo=atoi(argv[1]);if(argc>2)hi=atoi(argv[2]);check66(lo,hi);if(lo==0&&hi==8192)assert(supports==344&&leaves==43608&&consistent==5256&&tested==136080);cout<<"PASS rank66: range "<<lo<<" "<<hi<<" supports "<<supports<<" leaves "<<leaves<<" consistent "<<consistent<<" cross cases "<<tested<<" survive 0\n";}
