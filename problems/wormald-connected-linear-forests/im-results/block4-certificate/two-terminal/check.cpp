// Agent 2: exact finite closure for unary series-parallel networks.
// g++ -O3 -std=c++17 (assertions enabled); run from block4-certificate/.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using P=array<int,7>; // cR,pL,pR (pR=0 iff connected),d2..d5
using Root=array<int,5>;
struct PH {size_t operator()(const P&p) const {size_t x=0;for(int a:p)x=x*131+a;return x;}};
int M=3; vector<P> ps;unordered_map<P,int,PH> ids;
vector<int> rs;vector<vector<Root>> fs;
int sg(int c){return 1-2*c;}
int id(P p){
 if(p[2]==0){if(p[0]!=0||p[1]<0||p[1]>3)return -1;}
 else if(p[0]<0||p[0]>1||p[1]<1||p[1]>4||p[2]<1||p[2]>4)return -1;
 int sum=0;for(int j=0;j<4;j++){if(abs(p[3+j])>M)return -1;sum+=(j+2)*p[3+j];}
 assert(sum+p[1]+sg(p[0])*p[2]==0);
 auto [it,ins]=ids.emplace(p,ps.size());if(ins)ps.push_back(p);return it->second;
}
void push(vector<int>&a,P p){int i=id(p);if(i>=0)a.push_back(i);}
void uniq(vector<int>&a){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());}
vector<int> atom(int i){vector<int> out;for(auto q:fs[i]){
 int p=q[0];P a{0,1,0,0,0,0,0};for(int j=0;j<4;j++)a[3+j]=-q[1+j];if(p+1<=5){a[p+2]--;push(out,a);}
 a={1,p+1,1,0,0,0,0};for(int j=0;j<4;j++)a[3+j]=q[1+j];push(out,a);
 a={1,1,p+1,0,0,0,0};for(int j=0;j<4;j++)a[3+j]=-q[1+j];push(out,a);
 }uniq(out);return out;}
vector<int> splice(P a,P b){
 P z{};z[0]=a[0]^b[0];for(int j=0;j<4;j++)z[3+j]=a[3+j]+sg(a[0])*b[3+j];
 if(!a[2]&&!b[2]){z[1]=a[1]+b[1];z[2]=0;}
 else if(!a[2]){z[1]=a[1]+b[1];z[2]=b[2];}
 else if(!b[2]){z[1]=a[1];z[2]=a[2]+b[1];}
 else{int k=a[2]+b[1];if(k<2||k>5)return {};z[1]=a[1];z[2]=b[2];z[k+1]+=sg(a[0]);}
 vector<int> out;push(out,z);return out;
}
vector<int> forked(P a,P b){vector<int> out;for(int s=0;s<2;s++)for(int t=0;t<2;t++)for(int r=0;r<2;r++){
 if(s==0&&t==0)continue;int av=s^a[0],bv=t^b[0];if(av==r&&bv==r)continue;
 P z{r,-1,-1,0,0,0,0};for(int j=0;j<4;j++)z[3+j]=sg(s)*a[3+j]+sg(t)*b[3+j];bool ok=true;
 auto comp=[&](int c,int k,bool left,bool right){
 if(!left&&!right){if(k<2||k>5){ok=false;return;}z[k+1]+=sg(c);}
 else if(left&&right){z[1]=k;z[2]=0;}
 else if(left)z[1]=k;else z[2]=k;
 };
 for(int c=0;c<2&&ok;c++){
 int conn=(a[2]==0&&s==c)+(b[2]==0&&t==c);if(conn==2){ok=false;break;}
 int l=1,rr=1,w=0;
 if(a[2]){if(s==c)l+=a[1];if(av==c)rr+=a[2];}else if(s==c)w+=a[1];
 if(b[2]){if(t==c)l+=b[1];if(bv==c)rr+=b[2];}else if(t==c)w+=b[1];
 if(conn)comp(c,l+rr+w,c==0,c==r);else{comp(c,l,c==0,false);comp(c,rr,false,c==r);}
 }
 if(ok)push(out,z);
 }uniq(out);return out;}
vector<Root> close(const vector<int>&a){vector<Root> out;for(int i:a){auto p=ps[i];if(!p[2])continue;
 if(p[0]==0){int k=1+p[1]+p[2];if(k<=5){Root q{1,0,0,0,0};for(int j=0;j<4;j++)q[j+1]=-p[j+3];q[k-1]--;out.push_back(q);}}
 else{Root q{1+p[1],0,0,0,0};for(int j=0;j<4;j++)q[j+1]=p[j+3];q[p[2]]--;out.push_back(q);q={1+p[2],0,0,0,0};for(int j=0;j<4;j++)q[j+1]=-p[j+3];q[p[1]]--;out.push_back(q);}
 }sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;}
using Bits=vector<uint64_t>;
struct Op{int op,side,other,r;string name;vector<vector<int>> delta;vector<Bits> masks;};
vector<Op> ops;vector<vector<int>> prim;vector<int> pr;
Bits bits(const vector<int>&a,int W){Bits b(W);for(int i:a)b[i/64]|=1ull<<(i%64);return b;}
bool subset(const Bits&a,const Bits&b){for(int i=0;i<(int)a.size();i++)if(a[i]&~b[i])return false;return true;}
int card(const Bits&a){int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
Bits step(const Bits&a,const Op&o){Bits b(a.size());for(int j=0;j<(int)a.size();j++)for(uint64_t x=a[j];x;x&=x-1){const auto&v=o.masks[64*j+__builtin_ctzll(x)];for(int k=0;k<(int)b.size();k++)b[k]|=v[k];}return b;}
struct Node{int r,k;Bits a;int parent,op,base,sz;bool live=true;};vector<Node> nodes;vector<int> anti[2][3];
string expr(int i){auto &n=nodes[i];if(n.parent<0)return n.base==0?"E":to_string(n.base-1);auto &o=ops[n.op];string p=expr(n.parent),q=o.other==0?"E":to_string(o.other-1);return o.op?"P("+p+","+q+")":(o.side?"S("+q+","+p+")":"S("+p+","+q+")");}
long long tested=0;int maxnodes=300000,W;
vector<array<uint64_t,3>> rm;vector<array<uint64_t,3>> fm;
bool accept(int r,const Bits&a){array<uint64_t,3> m{};for(int j=0;j<W;j++)for(uint64_t x=a[j];x;x&=x-1){auto &v=rm[j*64+__builtin_ctzll(x)];for(int k=0;k<3;k++)m[k]|=v[k];}for(int i=0;i<16;i++)if(rs[i]==r+1&&(fm[i][0]&m[0])==fm[i][0]&&(fm[i][1]&m[1])==fm[i][1]&&(fm[i][2]&m[2])==fm[i][2])return true;return false;}
bool ring(const Bits&a){
 for(int j=0;j<W;j++)for(uint64_t x=a[j];x;x&=x-1){
  const auto &p=ps[64*j+__builtin_ctzll(x)];
  if(p[0]||!p[2])continue;int k=p[1]+p[2];if(k<2||k>5)continue;
  bool eq=true;for(int h=0;h<4;h++)if(p[3+h]+(h==k-2))eq=false;
  if(eq)return true;
 }return false;
}
bool variableunit(const Bits&a){
 for(int j=0;j<W;j++)for(uint64_t x=a[j];x;x&=x-1){
  auto p=ps[64*j+__builtin_ctzll(x)];if(!p[2])continue;
  int e[4],t=0,sum=0;
  for(int h=0;h<4;h++){
   e[h]=p[3+h]-(1+sg(p[0]))*((h==1?2:0)-(h==3?1:0))+(h==p[1]-1)+sg(p[0])*(h==p[2]-1);
   sum+=(h+2)*e[h];t+=e[h];
  }
  assert(sum==0);int b=-e[3]-t,g=b-e[2];
  if(abs(t)<=1&&abs(b)<=1&&abs(g)<=1)return true;
 }
 return false;
}
void insert(int r,int k,Bits a,int parent,int op,int base){auto &A=anti[r/2][k];int sz=card(a);
 for(int i:A)if(nodes[i].sz<=sz&&subset(nodes[i].a,a))return;
 int i=nodes.size();nodes.push_back({r,k,move(a),parent,op,base,sz,true});
 if(k==2&&!accept(r,nodes[i].a)){cerr<<"FAIL r="<<r<<" expr="<<expr(i)<<" states="<<sz<<" tested="<<tested<<" nodes="<<nodes.size()<<"\n";exit(2);}
 vector<int>B;for(int j:A){if(sz<=nodes[j].sz&&subset(nodes[i].a,nodes[j].a))nodes[j].live=false;else B.push_back(j);}A.swap(B);A.push_back(i);if(nodes.size()>maxnodes){cerr<<"LIMIT\n";exit(3);}
}
int main(int argc,char**argv){if(argc>1)M=stoi(argv[1]);if(argc>2)maxnodes=stoi(argv[2]);ifstream in("profiles.txt");string line;while(getline(in,line)){istringstream ss(line);int r;ss>>r;rs.push_back(r);string s;vector<Root>f;while(ss>>s){replace(s.begin(),s.end(),',',' ');istringstream t(s);Root q;for(auto &x:q)t>>x;f.push_back(q);}sort(f.begin(),f.end());fs.push_back(f);}assert(fs.size()==16);
 prim.push_back({id({0,0,0,0,0,0,0})});pr.push_back(0);for(int i=0;i<16;i++){prim.push_back(atom(i));pr.push_back((rs[i]+1)%4);}
 // Unary operations: concatenate with any child, or fork with wire/child.
 for(int j=0;j<(int)prim.size();j++){if(j){ops.push_back({0,0,j,pr[j],"S-right",{}, {}});ops.push_back({0,1,j,pr[j],"S-left",{}, {}});}ops.push_back({1,0,j,(pr[j]+2)%4,"P",{}, {}});}
 // Build exact finite state universe by closure of individual profiles.
 for(size_t i=0;i<ps.size();i++){P a=ps[i];for(auto &o:ops){vector<int>out;for(int j:prim[o.other]){P b=ps[j];auto v=o.op?forked(a,b):(o.side?splice(b,a):splice(a,b));out.insert(out.end(),v.begin(),v.end());}uniq(out);o.delta.push_back(move(out));}}
 W=(ps.size()+63)/64;for(auto &o:ops){for(auto &a:o.delta)o.masks.push_back(bits(a,W));o.delta.clear();o.delta.shrink_to_fit();}
 map<Root,int> ri;for(auto &f:fs)for(auto &q:f)if(!ri.count(q))ri[q]=ri.size();assert(ri.size()<=192);for(auto &f:fs){array<uint64_t,3> b{};for(auto q:f){int j=ri.at(q);b[j/64]|=1ull<<(j%64);}fm.push_back(b);}for(int i=0;i<(int)ps.size();i++){array<uint64_t,3>b{};for(auto q:close({i})){auto it=ri.find(q);if(it!=ri.end()){int j=it->second;b[j/64]|=1ull<<(j%64);}}rm.push_back(b);}
 cerr<<"AUTOM states="<<ps.size()<<" words="<<W<<" ops="<<ops.size()<<"\n";
 for(int j=0;j<(int)prim.size();j++)insert(pr[j],j?1:0,bits(prim[j],W),-1,-1,j);
 for(size_t i=0;i<nodes.size();i++){if(!nodes[i].live)continue;int r=nodes[i].r,k=nodes[i].k;Bits a=nodes[i].a;for(int j=0;j<(int)ops.size();j++){auto &o=ops[j];if(k==0&&(!o.op||!o.other))continue;tested++;insert((r+o.r)%4,2,step(a,o),i,j,-1);}if(i%1000==0){size_t live=0;for(auto &R:anti)for(auto &A:R)live+=A.size();cerr<<"i="<<i<<" n="<<nodes.size()<<" live="<<live<<" tested="<<tested<<"\n";}}
 cerr<<"DONE n="<<nodes.size()<<" states="<<ps.size()<<" tested="<<tested<<"\n";
 long long checks=0;int retained=0,ringchecks=0,variablechecks=0;for(auto &R:anti)for(auto &A:R)for(int i:A){retained++;auto &n=nodes[i];if(n.k){assert(variableunit(n.a));variablechecks++;}if(n.k==2){assert(accept(n.r,n.a));if(n.r==0){assert(ring(n.a));ringchecks++;}}for(auto &o:ops){if(n.k==0&&(!o.op||!o.other))continue;auto b=step(n.a,o);bool ok=false;for(int j:anti[((n.r+o.r)%4)/2][2])if(subset(nodes[j].a,b)){ok=true;break;}assert(ok);checks++;}}
 for(int j=0;j<(int)prim.size();j++){bool ok=false;auto b=bits(prim[j],W);for(int i:anti[pr[j]/2][j?1:0])if(subset(nodes[i].a,b)){ok=true;break;}assert(ok);}
 int pairs=0;for(int i=0;i<16;i++)for(int j=i+1;j<16;j++)if(rs[i]!=rs[j]){
  bool ok=false;for(auto a:fs[i])for(auto b:fs[j]){
   int k=a[0]+b[0];if(k<2||k>5)continue;bool eq=true;
   for(int h=1;h<5;h++)if(a[h]+b[h]+(h==k-1))eq=false;
   ok|=eq;
  }assert(ok);pairs++;
 }
 cout<<"retained="<<retained<<" closure="<<checks<<" ring="<<ringchecks<<" variable-unit="<<variablechecks<<" complementary-pairs="<<pairs<<"\n";
}
