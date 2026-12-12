// Residual-orbit singleton replacement closure. Only already excluded full-span
// two/three-double orbits are used. Lower-span and <=1-double replacements remain allowed.
#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <vector>
using namespace std;using V=array<int,4>;using Y=array<int,12>;const int p5[]={1,5,25,125},inv[]={0,1,3,2,4};
int mod(int x){x%=5;return x<0?x+5:x;}V dec(int x){V a{};for(int&v:a)v=x%5,x/=5;return a;}int enc(V a){int r=0;for(int j=0;j<4;j++)r+=p5[j]*mod(a[j]);return r;}
int add(int a,int b){V x=dec(a),y=dec(b);for(int j=0;j<4;j++)x[j]+=y[j];return enc(x);}int doubles(Y y){int n=0;for(int g=0;g<12;g+=4){array<int,4>a{y[g],y[g+1],y[g+2],y[g+3]};sort(a.begin(),a.end());n+=(a[0]==a[1]&&a[2]==a[3]&&a[0]!=a[2]);}return n;}
// Greedy basis normalization: each selected original vector corresponds to its unit coordinate.
// Track the original-coordinate linear map by row-reducing columns with an identity augmentation.
bool normalize(Y y,Y&z){array<array<int,8>,4>A{};array<V,4> bas{};int rank=0;for(int a:y){V v=dec(a);for(int j=0;j<rank;j++){int k=0;while(!bas[j][k])k++;int c=v[k];for(int h=0;h<4;h++)v[h]=mod(v[h]-c*bas[j][h]);}int k=0;while(k<4&&!v[k])k++;if(k==4)continue;int c=inv[v[k]];for(int h=0;h<4;h++)bas[rank][h]=mod(v[h]*c);V q=dec(a);for(int h=0;h<4;h++)A[h][rank]=q[h];if(++rank==4)break;}if(rank!=4)return false;for(int i=0;i<4;i++)A[i][4+i]=1;for(int i=0;i<4;i++){int j=i;while(j<4&&!A[j][i])j++;assert(j<4);swap(A[j],A[i]);int c=inv[A[i][i]];for(int k=0;k<8;k++)A[i][k]=mod(c*A[i][k]);for(int j=0;j<4;j++)if(j!=i){c=A[j][i];for(int k=0;k<8;k++)A[j][k]=mod(A[j][k]-c*A[i][k]);}}for(int i=0;i<12;i++){V x=dec(y[i]),t{};for(int j=0;j<4;j++)for(int k=0;k<4;k++)t[j]+=A[j][4+k]*x[k];z[i]=enc(t);}return true;}
vector<Y> perms;void setup(){array<int,3>rp{0,1,2};do{for(int a=1;a<4;a++)for(int b=1;b<4;b++)if(a!=b){array<int,4>L{0,a,b,a^b};for(int c=0;c<4;c++)for(int d=0;d<4;d++){array<int,3>t{c,d,c^d};Y p;for(int r=0;r<3;r++)for(int j=0;j<4;j++)p[4*r+j]=4*rp[r]+(L[j]^t[r]);perms.push_back(p);}}}while(next_permutation(rp.begin(),rp.end()));assert(perms.size()==576);}
Y canonical(Y y){Y ans;ans.fill(625);for(auto p:perms){Y q,z;for(int j=0;j<12;j++)q[j]=y[p[j]];assert(normalize(q,z));ans=min(ans,z);}return ans;}
struct C{Y y;array<set<int>,12>E;int S;vector<int>F;map<int,int>D;};
int main(int argc,char**argv){setup();assert(argc==6);ifstream f(argv[1]),d(argv[2]);ofstream o(argv[3]),od(argv[5]);assert(f&&d&&o&&od);string a,b;int i=0;set<int> big;ifstream ids(argv[4]);int idread;while(ids>>idread)big.insert(idread);assert(!big.empty());map<int,C> cases;vector<string> lines,dl;set<Y> keys;while(getline(f,a)){assert(getline(d,b));int id=i++;lines.push_back(b);dl.push_back(a);if(!big.count(id))continue;istringstream x(a),z(b);string h;x>>h;assert(h=="Y");C c;for(int&t:c.y)x>>t;for(int g=0;g<12;g++){int n;x>>n;for(int j=0,t;j<n;j++){x>>t;c.E[g].insert(t);}}int j,n;z>>j>>c.S>>n;assert(j==id);c.F.resize(n);for(int&t:c.F)z>>t;z>>n;for(int k=0,a,t;k<n;k++){z>>a>>t;c.D[a]=t;}assert(z);cases[id]=c;keys.insert(canonical(c.y));}assert(i==522&&!getline(d,b)&&cases.size()==big.size());
 for(auto&[id,c]:cases){int before=c.D.size();for(int g=0;g<12;g++){set<int> out;int low=0,one=0,ok=0;for(int a:c.E[g]){Y y=c.y,z;y[g]=a;if(doubles(y)<2){out.insert(a);one++;continue;}if(!normalize(y,z)){out.insert(a);low++;continue;}if(keys.count(canonical(y))){out.insert(a);ok++;}}assert(out.count(c.y[g]));cerr<<id<<" g "<<g<<" "<<c.E[g].size()<<" -> "<<out.size()<<" (<=1-double "<<one<<", lower-span "<<low<<", residual "<<ok<<")\n";c.E[g]=move(out);}map<int,int> D;for(int g=0;g<12;g++)for(int a:c.E[g])for(int b:c.E[g]){int s=add(a,b);auto it=c.D.find(s);if(it!=c.D.end()&&(it->second>>g&1))D[s]|=1<<g;}c.D=move(D);ostringstream out;out<<id<<' '<<c.S<<' '<<c.F.size();for(int t:c.F)out<<' '<<t;out<<' '<<c.D.size();for(auto [a,t]:c.D)out<<' '<<a<<' '<<t;lines[id]=out.str();ostringstream direct;direct<<"Y";for(int z:c.y)direct<<' '<<z;for(auto&ds:c.E){direct<<' '<<ds.size();for(int z:ds)direct<<' '<<z;}dl[id]=direct.str();cerr<<"CASE "<<id<<" "<<before<<" -> "<<c.D.size()<<'\n';}
 for(auto&s:lines)o<<s<<'\n';for(auto&s:dl)od<<s<<'\n';}
