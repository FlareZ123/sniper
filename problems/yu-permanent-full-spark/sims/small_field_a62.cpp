// Exact small-field Yu A6.2 census. C++17; no external libraries.
// g++ -O3 -std=c++17 small_field_a62.cpp -o a62 && ./a62 5 && ./a62 7
// Optional: ./a62 11 1 2 3 7 --kernel (all four q=11 column orbits use last slope 4,5,6,7).
#include <array>
#include <vector>
#include <map>
#include <unordered_map>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <string>
using namespace std;
using R=array<int,6>; using C=array<int,4>; using V=array<int,15>; using Q=array<int,10>;
int p,inv[100]; C slopes={1,2,3,4};
vector<R> rows; vector<C> coords;
vector<array<int,2>> pairs,bpairs; vector<array<int,6>> split1,split2;
int pi[6][6];
int mod(int x){ x%=p; return x<0?x+p:x; }
R eval(C x){ R r{}; int s=0,t=0; for(int j=0;j<4;j++){r[j+1]=x[j];s+=x[j];t+=slopes[j]*x[j];} r[0]=mod(-s);r[5]=mod(-t);return r; }
V pairprod(R a,R b){V u{};for(int k=0;k<15;k++){auto [i,j]=pairs[k];u[k]=mod(a[i]*b[j]+a[j]*b[i]);}return u;}
Q quadprod(C a,C b){Q u{};for(int k=0;k<10;k++){auto [i,j]=bpairs[k];u[k]=mod(a[i]*b[j]+(i==j?0:a[j]*b[i]));}return u;}
uint64_t normkey(Q q){int i=0;while(i<10&&!q[i])i++;if(i==10)return 0;int t=inv[q[i]];uint64_t z=0;for(int j=9;j>=0;j--)z=z*p+mod(t*q[j]);return z;}
int contract(const V&u,const V&v,int i){int s=0;for(int k=0;k<6;k++)s+=u[split1[i][k]]*v[split2[i][k]];return mod(s);}
bool independent(int a,int b,int c,int d){int mat[4][4];int ids[4]={a,b,c,d};for(int i=0;i<4;i++)for(int j=0;j<4;j++)mat[i][j]=coords[ids[i]][j];for(int i=0;i<4;i++){int j=i;while(j<4&&!mat[j][i])j++;if(j==4)return false;if(j!=i)for(int k=i;k<4;k++)swap(mat[i][k],mat[j][k]);for(j=i+1;j<4;j++)if(mat[j][i])for(int k=i+1;k<4;k++)mat[j][k]=mod(mat[i][i]*mat[j][k]-mat[j][i]*mat[i][k]);}return true;}
vector<Q> kernel(const V&v,const vector<V>&B){int M[15][10]{};for(int i=0;i<15;i++)for(int j=0;j<10;j++)M[i][j]=contract(v,B[j],i);int r=0;vector<int>pivot,free;for(int j=0;j<10;j++){int k=r;while(k<15&&!M[k][j])k++;if(k==15){free.push_back(j);continue;}for(int l=0;l<10;l++)swap(M[r][l],M[k][l]);int t=inv[M[r][j]];for(int l=0;l<10;l++)M[r][l]=mod(t*M[r][l]);for(k=0;k<15;k++)if(k!=r){t=M[k][j];for(int l=0;l<10;l++)M[k][l]=mod(M[k][l]-t*M[r][l]);}pivot.push_back(j);r++;}vector<Q>ns;for(int j:free){Q q{};q[j]=1;for(int i=0;i<r;i++)q[pivot[i]]=mod(-M[i][j]);ns.push_back(q);}return ns;}
int main(int argc,char**argv){assert(argc>=2);p=stoi(argv[1]);assert(p==5||p==7||p==11);bool direct=true;vector<int> custom;for(int i=2;i<argc;i++){if(string(argv[i])=="--kernel")direct=false;else custom.push_back(stoi(argv[i]));}if(!custom.empty()){assert(custom.size()==4);copy(custom.begin(),custom.end(),slopes.begin());}for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;assert(inv[i]);}
for(int z=1;z<p*p*p*p;z++){int a=z;C x{};for(int j=0;j<4;j++){x[j]=a%p;a/=p;}int j=0;while(!x[j])j++;if(x[j]!=1)continue;rows.push_back(eval(x));coords.push_back(x);}
int N=rows.size();assert(N==p*p*p+p*p+p+1);
for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){pi[i][j]=pi[j][i]=pairs.size();pairs.push_back({i,j});}
for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=j+1;k<6;k++)for(int l=k+1;l<6;l++){split1.push_back({pi[i][j],pi[i][k],pi[i][l],pi[j][k],pi[j][l],pi[k][l]});split2.push_back({pi[k][l],pi[j][l],pi[j][k],pi[i][l],pi[i][k],pi[i][j]});}assert(split1.size()==15);
if(direct){assert(p<=7);vector<V>P(N*N);for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)P[a*N+b]=pairprod(rows[a],rows[b]);uint64_t total=0,zeros=0,bases=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){total++;bool ok=true;for(int j=0;j<15;j++)if(contract(P[a*N+b],P[c*N+d],j)){ok=false;break;}if(!ok)continue;zeros++;if(independent(a,b,c,d))bases++;}cout<<"direct q="<<p<<" N="<<N<<" total="<<total<<" zero="<<zeros<<" bases="<<bases<<endl;assert(bases==0);if(custom.empty())assert((p==5&&total==23738715&&zeros==220)||(p==7&&total==1050739900&&zeros==141));}
vector<V>B;for(int i=0;i<4;i++)for(int j=i;j<4;j++){bpairs.push_back({i,j});C a{},b{};a[i]=b[j]=1;B.push_back(pairprod(eval(a),eval(b)));}
unordered_map<uint64_t,pair<int,int>> db;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){auto key=normkey(quadprod(coords[a],coords[b]));assert(key&&!db.count(key));db[key]={a,b};}
map<int,int>dims;uint64_t tested=0,hit=0,basis=0;
for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){auto ns=kernel(pairprod(rows[a],rows[b]),B);int d=ns.size();dims[d]++;int n=1;for(int k=0;k<d;k++)n*=p;for(int z=1;z<n;z++){int t=z;while(t%p==0)t/=p;if(t%p!=1)continue;t=z;Q q{};for(int j=0;j<d;j++){int c=t%p;t/=p;for(int k=0;k<10;k++)q[k]=mod(q[k]+c*ns[j][k]);}tested++;auto it=db.find(normkey(q));if(it==db.end())continue;auto [c,e]=it->second;if(a==c||a==e||b==c||b==e)continue;hit++;if(independent(a,b,c,e)){basis++;cout<<"HIT "<<a<<' '<<b<<' '<<c<<' '<<e<<endl;}}}
cout<<"kernel q="<<p<<" N="<<N<<" dims=";for(auto [d,k]:dims)cout<<d<<":"<<k<<",";cout<<" tested="<<tested<<" hit="<<hit<<" bases="<<basis<<endl;
if(p<=7&&custom.empty()){assert(basis==0);assert((p==5&&hit==1320&&tested==6295)||(p==7&&hit==846&&tested==15120));}
}
