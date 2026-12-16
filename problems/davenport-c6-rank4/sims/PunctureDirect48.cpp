// Exact rank-independent endpoint-domain computation for family B, p=5.
// Input: one line per tuple, 12 base-five encoded labels, optionally
// followed by the old domain sizes/values (all positions or positions 4..11).
// Output: 12 labels followed by all 12 new sizes/values. No top-rank tests.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <sstream>
#include <algorithm>
#include <cassert>
#include <map>
#include <cstdint>
using namespace std;
using Vec=vector<int>;
using V4=array<int,4>;
using Tuple=array<int,12>;
int mod(int x){x%=5;return x<0?x+5:x;}
int inv(int x){static const int tab[]={0,1,3,2,4};assert(x>0&&x<5);return tab[x];}
int add[625][625],neg[625],mul3[625];
V4 digits[625];
int encode(const V4&v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
vector<V4> exps;
vector<int> quad;
int cubic[10][4];
int ev[625][35];
vector<int> masks;
int exponentIndex(const V4&a){auto it=find(exps.begin(),exps.end(),a);assert(it!=exps.end());return it-exps.begin();}
void prep(){
 for(int x=0;x<625;x++){int a=x;for(int &v:digits[x]){v=a%5;a/=5;}V4 z{},w{};for(int i=0;i<4;i++){z[i]=mod(-digits[x][i]);w[i]=mod(3*digits[x][i]);}neg[x]=encode(z);mul3[x]=encode(w);}
 for(int x=0;x<625;x++)for(int y=0;y<625;y++){V4 v;for(int i=0;i<4;i++)v[i]=mod(digits[x][i]+digits[y][i]);add[x][y]=encode(v);}
 for(int d=0;d<=3;d++)for(int a=0;a<=d;a++)for(int b=0;b<=d-a;b++)for(int c=0;c<=d-a-b;c++){int e=d-a-b-c;exps.push_back({a,b,c,e});if(d==2)quad.push_back(exps.size()-1);}
 assert(exps.size()==35&&quad.size()==10);
 for(int i=0;i<10;i++)for(int k=0;k<4;k++){V4 a=exps[quad[i]];a[k]++;cubic[i][k]=exponentIndex(a);}
 for(int x=0;x<625;x++)for(int i=0;i<35;i++){int v=1;for(int k=0;k<4;k++)for(int j=0;j<exps[i][k];j++)v=mod(v*digits[x][k]);ev[x][i]=v;}
 for(int m=0;m<4096;m++){int x=0;for(int j=0;j<12;j++)if(m>>j&1)x^=j+4;if(!x)masks.push_back(m);}assert(masks.size()==256);
}
struct Lin{
 int n,rank=0;vector<Vec> p;bool ok=true;
 explicit Lin(int n):n(n),p(n){}
 bool push(Vec v){assert((int)v.size()==n+1);if(!ok)return false;for(int i=0;i<n;i++)if(v[i]){if(p[i].empty()){int a=inv(v[i]);for(int j=i;j<=n;j++)v[j]=mod(v[j]*a);p[i]=move(v);rank++;return true;}int a=v[i];for(int j=i;j<=n;j++)v[j]=mod(v[j]-a*p[i][j]);}if(v[n])ok=false;return ok;}
 // First vector is the particular solution; the others are homogeneous basis.
 vector<Vec> affine()const{assert(ok);vector<Vec>out;for(int f=-1;f<n;f++){if(f>=0&&!p[f].empty())continue;Vec v(n);if(f>=0)v[f]=1;for(int i=n-1;i>=0;i--)if(!p[i].empty()){int a=f<0?p[i][n]:0;for(int j=i+1;j<n;j++)a-=p[i][j]*v[j];v[i]=mod(a);}out.push_back(move(v));}assert((int)out.size()==n-rank+1);return out;}
};
// Return the 11 even coefficients of q(x+c): ten quadratic, then constant.
array<int,11> even(const Vec&q,int c){array<int,11>w{};for(int i=0;i<10;i++){int t=q[quad[i]];for(int k=0;k<4;k++)t+=(exps[quad[i]][k]+1)*digits[c][k]*q[cubic[i][k]];w[i]=mod(t);}int t=0;for(int j=0;j<35;j++)t+=q[j]*ev[c][j];w[10]=mod(t);return w;}
vector<int> domain(const Tuple&y,int g,int&rank,int&points){
 // q(-sum_{j in E} y_j)=delta_empty for the 128 zero masks not containing g.
 Lin s(35);map<int,int> targets;int n=0,fixed=0;
 for(int j=0;j<12;j++)if(j!=g)fixed=add[fixed][y[j]];
 for(int m:masks)if(!(m>>g&1)){n++;int a=0;for(int j=0;j<12;j++)if(m>>j&1)a=add[a][y[j]];a=neg[a];int rhs=m==0;auto [it,fresh]=targets.emplace(a,rhs);assert(it->second==rhs);if(fresh){Vec r(ev[a],ev[a]+35);r.push_back(rhs);assert(s.push(move(r)));}}
 assert(n==128&&s.ok);rank=s.rank;points=targets.size();auto af=s.affine();int f=af.size()-1;
 vector<int> out;
 for(int z=0;z<625;z++){
  // S = -fixed-z; its center is S/2 = 3*S modulo 5.
  int c=mul3[neg[add[fixed][z]]];
  vector<array<int,11>> W;W.reserve(af.size());for(auto&q:af)W.push_back(even(q,c));
  Lin h(f);for(int i=0;i<11&&h.ok;i++){Vec r(f+1);for(int j=0;j<f;j++)r[j]=W[j+1][i];r[f]=mod(-W[0][i]);h.push(move(r));}
  if(h.ok)out.push_back(z);
 }
 assert(binary_search(out.begin(),out.end(),y[g]));return out;
}
int main(int argc,char**argv){assert(argc>=2);prep();ifstream in(argv[1]);assert(in);int oldStart=argc>2?stoi(argv[2]):12;assert(oldStart==0||oldStart==4||oldStart==12);string line;map<int,uint64_t> ranks,points,sizes,extra;uint64_t total=0,oldtotal=0,added=0,cases=0,changed=0;while(getline(in,line)){
  if(line.empty())continue;istringstream is(line);Tuple y;for(int&x:y){is>>x;assert(is&&x>=0&&x<625);}array<vector<int>,12>old;
  for(int g=oldStart;g<12;g++){int n;is>>n;assert(is&&n>0);while(n--){int x;is>>x;assert(is&&x>=0&&x<625);old[g].push_back(x);oldtotal++;}}
  int unexpected;assert(!(is>>unexpected));bool enlarged=false;for(int x:y)cout<<x<<" ";
  for(int g=0;g<12;g++){int r,k;auto d=domain(y,g,r,k);ranks[r]++;points[k]++;sizes[d.size()]++;total+=d.size();if(g>=oldStart){for(int x:old[g])assert(binary_search(d.begin(),d.end(),x));int a=d.size()-old[g].size();extra[a]++;added+=a;if(a)enlarged=true;}cout<<d.size()<<" ";for(int x:d)cout<<x<<" ";}cout<<"\n";cases++;changed+=enlarged;
 }
 cerr<<"cases "<<cases<<" changed "<<changed<<" old endpoints "<<oldtotal<<" new total "<<total<<" added compared positions "<<added<<"\n";
 for(auto [k,v]:ranks)cerr<<"rank "<<k<<" "<<v<<"\n";for(auto [k,v]:points)cerr<<"distinct "<<k<<" "<<v<<"\n";for(auto [k,v]:sizes)cerr<<"size "<<k<<" "<<v<<"\n";for(auto [k,v]:extra)cerr<<"added "<<k<<" "<<v<<"\n";
}
