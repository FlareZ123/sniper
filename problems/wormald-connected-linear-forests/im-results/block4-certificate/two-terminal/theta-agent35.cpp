// Agent 35, 2026-11-30: all-size theta closure with the 20-family palette.
// Build g++ -O3 -std=c++17; run from block4-certificate: ./theta 2 2
// Transition formulas adapted from Agent 2's two-terminal/check.cpp.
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
using P=array<int,7>;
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
vector<Root> close(const P&p){vector<Root> out;if(!p[2])return out;
 if(p[0]==0){int k=1+p[1]+p[2];if(k<=5){Root q{1,0,0,0,0};for(int j=0;j<4;j++)q[j+1]=-p[j+3];q[k-1]--;out.push_back(q);}}
 else{Root q{1+p[1],0,0,0,0};for(int j=0;j<4;j++)q[j+1]=p[j+3];q[p[2]]--;out.push_back(q);q={1+p[2],0,0,0,0};for(int j=0;j<4;j++)q[j+1]=-p[j+3];q[p[1]]--;out.push_back(q);}
 return out;}
using Bits=vector<uint64_t>;
struct Op{int side,other,r;vector<Bits> masks;};
vector<Op> ops;vector<vector<int>> prim;vector<int> pr;
Bits bits(const vector<int>&a,int W){Bits b(W);for(int i:a)b[i/64]|=1ull<<(i%64);return b;}
bool subset(const Bits&a,const Bits&b){for(int i=0;i<(int)a.size();i++)if(a[i]&~b[i])return false;return true;}
int card(const Bits&a){int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
vector<int> indices(const Bits&a){vector<int> v;for(int j=0;j<(int)a.size();j++)for(uint64_t x=a[j];x;x&=x-1)v.push_back(64*j+__builtin_ctzll(x));return v;}
Bits step(const Bits&a,const Op&o){Bits b(a.size());for(int j=0;j<(int)a.size();j++)for(uint64_t x=a[j];x;x&=x-1){const auto&v=o.masks[64*j+__builtin_ctzll(x)];for(int k=0;k<(int)b.size();k++)b[k]|=v[k];}return b;}
struct Node{int r,k;Bits a;int parent,op,base,sz;bool live=true;};vector<Node> nodes;vector<int> anti[2][2];
string expr(int i){auto &n=nodes[i];if(n.parent<0)return n.base==0?"E":to_string(n.base-1);auto &o=ops[n.op];string p=expr(n.parent),q=to_string(o.other-1);return o.side?q+","+p:p+","+q;}
int W,maxnodes=300000;
void insert(int r,int k,Bits a,int parent,int op,int base){auto &A=anti[r/2][k];int sz=card(a);
 for(int i:A)if(nodes[i].sz<=sz&&subset(nodes[i].a,a))return;
 int i=nodes.size();nodes.push_back({r,k,move(a),parent,op,base,sz,true});
 vector<int>B;for(int j:A){if(sz<=nodes[j].sz&&subset(nodes[i].a,nodes[j].a))nodes[j].live=false;else B.push_back(j);}A.swap(B);A.push_back(i);if(nodes.size()>maxnodes){cerr<<"LIMIT\n";exit(3);}
}
int main(int argc,char**argv){if(argc>1)M=stoi(argv[1]);ifstream in(argc>3?argv[3]:"profiles20-agent36.txt");string line;while(getline(in,line)){istringstream ss(line);int r;ss>>r;rs.push_back(r);string s;vector<Root>f;while(ss>>s){replace(s.begin(),s.end(),',',' ');istringstream t(s);Root q;for(auto &x:q)t>>x;f.push_back(q);}sort(f.begin(),f.end());fs.push_back(f);}assert(fs.size()==20);
 prim.push_back({id({0,0,0,0,0,0,0})});pr.push_back(0);for(int i=0;i<(int)fs.size();i++){prim.push_back(atom(i));pr.push_back((rs[i]+1)%4);}
 // Pre-enumerate all legal profile states (to permit fork operations later).
 for(int c=0;c<2;c++)for(int a=0;a<=4;a++)for(int b=0;b<=4;b++)for(int d2=-M;d2<=M;d2++)for(int d3=-M;d3<=M;d3++)for(int d4=-M;d4<=M;d4++)for(int d5=-M;d5<=M;d5++)if(2*d2+3*d3+4*d4+5*d5+a+sg(c)*b==0)id({c,a,b,d2,d3,d4,d5});
 W=(ps.size()+63)/64;int N=ps.size();
 for(int j=1;j<(int)prim.size();j++)for(int s=0;s<2;s++){
  Op o{s,j,pr[j],{}};for(P a:ps){vector<int>out;for(int v:prim[j]){auto z=s?splice(ps[v],a):splice(a,ps[v]);out.insert(out.end(),z.begin(),z.end());}o.masks.push_back(bits(out,W));}ops.push_back(move(o));
 }
 assert((int)ps.size()==N);cerr<<"states="<<N<<" words="<<W<<"\n";
 for(int j=0;j<(int)prim.size();j++)insert(pr[j],!!j,bits(prim[j],W),-1,-1,j);
 long long tested=0;for(size_t i=0;i<nodes.size();i++){if(!nodes[i].live)continue;int r=nodes[i].r,k=nodes[i].k;Bits a=nodes[i].a;for(int j=0;j<(int)ops.size();j++)if(!ops[j].side){auto &o=ops[j];tested++;insert((r+o.r)%4,1,step(a,o),i,j,-1);}if(i%100==0){size_t live=0;for(auto &R:anti)for(auto &A:R)live+=A.size();cerr<<"i="<<i<<" n="<<nodes.size()<<" live="<<live<<" tested="<<tested<<"\n";}}
 ofstream pf("states.txt"); for(auto p:ps){for(int x:p)pf<<x<<" ";pf<<"\n";} size_t total=0;ofstream out("pathsets.txt");for(auto &R:anti)for(auto &A:R)for(int i:A){total++;out<<nodes[i].r<<" "<<nodes[i].k<<" "<<expr(i)<<" "<<nodes[i].sz;for(int j:indices(nodes[i].a))out<<" "<<j;out<<"\n";}
 cerr<<"PATH DONE "<<total<<" nodes="<<nodes.size()<<" tested="<<tested<<"\n";

 // Partition path antichain by low-discrepancy signatures, retaining FULL intersection.
 int lim=argc>2?stoi(argv[2]):2;
 struct Group{int r,k;Bits a;vector<int> members;int left=-1,right=-1;};vector<Group> groups;vector<int> tops;
 auto makeGroup=[&](vector<int> v){assert(!v.empty());Bits b=nodes[v[0]].a;for(int j:v){assert(nodes[j].r==nodes[v[0]].r&&nodes[j].k==nodes[v[0]].k);for(int h=0;h<W;h++)b[h]&=nodes[j].a[h];}int i=groups.size();groups.push_back({nodes[v[0]].r,nodes[v[0]].k,move(b),move(v)});return i;};
 for(auto &R:anti)for(auto &A:R){if(A.empty())continue;vector<Bits> S;for(int i:A){Bits v=nodes[i].a;for(int j:indices(v)){int norm=0;for(int h=3;h<7;h++)norm+=abs(ps[j][h]);if(norm>lim)v[j/64]&=~(1ull<<(j%64));}S.push_back(move(v));}sort(S.begin(),S.end(),[](auto&a,auto&b){return card(a)<card(b);});vector<Bits> U;for(auto &v:S){bool ok=true;for(auto &u:U)if(subset(u,v)){ok=false;break;}if(ok)U.push_back(move(v));}reverse(U.begin(),U.end());vector<vector<int>> assign(U.size());for(int i:A){bool found=false;for(int j=0;j<(int)U.size();j++)if(subset(U[j],nodes[i].a)){assign[j].push_back(i);found=true;break;}assert(found);}for(auto&v:assign)if(!v.empty())tops.push_back(makeGroup(move(v)));}
 cerr<<"GROUPED "<<tops.size()<<" lim="<<lim<<"\n";
 auto split=[&](int i){if(groups[i].left>=0)return;auto v=groups[i].members;assert(v.size()>1);int best=-1,score=0;vector<int> cnt(ps.size());for(int j:v)for(int h:indices(nodes[j].a))cnt[h]++;for(int h=0;h<(int)cnt.size();h++){int s=min(cnt[h],int(v.size())-cnt[h]);if(s>score){best=h;score=s;}}assert(best>=0);vector<int>a,b;for(int j:v)((nodes[j].a[best/64]>>(best%64))&1?a:b).push_back(j);int l=makeGroup(move(a)),r=makeGroup(move(b));groups[i].left=l;groups[i].right=r;};
 // Check that the exact path antichain really is forward closed.
 long long checks=0;
 for(auto &R:anti)for(auto &A:R)for(int i:A){auto &n=nodes[i];for(int j=0;j<(int)ops.size();j++)if(!ops[j].side){auto b=step(n.a,ops[j]);bool ok=false;for(int h:anti[((n.r+ops[j].r)%4)/2][1])if(subset(nodes[h].a,b)){ok=true;break;}assert(ok);checks++;}}
 for(int j=0;j<(int)prim.size();j++){auto b=bits(prim[j],W);bool ok=false;for(int h:anti[pr[j]/2][!!j])if(subset(nodes[h].a,b)){ok=true;break;}assert(ok);}
 cerr<<"PATH VERIFIED "<<checks<<"\n";
 // Enlarge the imbalance bound for the fork and parent-side paths.
 M=3;for(int c=0;c<2;c++)for(int a=0;a<=4;a++)for(int b=0;b<=4;b++)for(int d2=-M;d2<=M;d2++)for(int d3=-M;d3<=M;d3++)for(int d4=-M;d4<=M;d4++)for(int d5=-M;d5<=M;d5++)if(2*d2+3*d3+4*d4+5*d5+a+sg(c)*b==0)id({c,a,b,d2,d3,d4,d5});
 int W2=(ps.size()+63)/64;N=ps.size();
 // Recompute primitives at the enlarged bound.
 for(int j=1;j<(int)prim.size();j++)prim[j]=atom(j-1);
 ops.clear();for(int j=1;j<(int)prim.size();j++)for(int s=0;s<2;s++){
  Op o{s,j,pr[j],{}};for(P a:ps){vector<int>out;for(int v:prim[j]){auto z=s?splice(ps[v],a):splice(a,ps[v]);out.insert(out.end(),z.begin(),z.end());}o.masks.push_back(bits(out,W2));}ops.push_back(move(o));
 }
 assert((int)ps.size()==N);
 map<Root,int> ri;for(auto &f:fs)for(auto &q:f)if(!ri.count(q))ri[q]=ri.size();int WR=(ri.size()+63)/64;
 vector<Bits> fm,rm;for(auto &f:fs){vector<int> ids;for(auto q:f)ids.push_back(ri.at(q));fm.push_back(bits(ids,WR));}
 for(auto p:ps){vector<int> ids;for(auto q:close(p)){auto it=ri.find(q);if(it!=ri.end())ids.push_back(it->second);}rm.push_back(bits(ids,WR));}
 auto accepts=[&](int r,const Bits&a){Bits b(WR);for(int i:indices(a))for(int j=0;j<WR;j++)b[j]|=rm[i][j];for(int i=0;i<(int)fs.size();i++)if(rs[i]==r+1&&subset(fm[i],b))return true;return false;};

 // Exact acceptance and inductive closure. A set is good if every extension by
 // any child on either end eventually closes to an allowed rooted family.
 struct Theta{int r,sz;Bits a;bool live=true;};vector<Theta>T;vector<int>TA[2];
 auto containsGood=[&](int r,const Bits&a){int sz=card(a);for(int i:TA[r/2])if(T[i].sz<=sz&&subset(T[i].a,a))return true;return false;};
 auto addGood=[&](int r,Bits a){auto&A=TA[r/2];int sz=card(a);if(containsGood(r,a))return;int i=T.size();T.push_back({r,sz,move(a),true});vector<int>B;for(int j:A){if(sz<=T[j].sz&&subset(T[i].a,T[j].a))T[j].live=false;else B.push_back(j);}A.swap(B);A.push_back(i);};
 vector<vector<Bits>> bad(2);long long trials=0,steps=0,failed=0,successful=0;int maxTrial=0;
 auto knownBad=[&](int r,const Bits&a){for(auto &b:bad[r/2])if(subset(a,b))return true;return false;};
 auto rememberBad=[&](int r,Bits a){auto&B=bad[r/2];if(knownBad(r,a))return;B.erase(remove_if(B.begin(),B.end(),[&](auto&b){return subset(b,a);}),B.end());B.push_back(move(a));};
 auto good=[&](int r,const Bits&seed){
  if(containsGood(r,seed))return true;if(knownBad(r,seed))return false;
  trials++;vector<Theta> local;vector<int> A[2];bool ok=true;
  auto ins=[&](int s,Bits b){if(containsGood(s,b))return;int sz=card(b);for(int i:A[s/2])if(local[i].sz<=sz&&subset(local[i].a,b))return;if(knownBad(s,b)||!accepts(s,b)){rememberBad(s,move(b));ok=false;return;}int i=local.size();local.push_back({s,sz,move(b),true});vector<int>B;for(int j:A[s/2]){if(sz<=local[j].sz&&subset(local[i].a,local[j].a))local[j].live=false;else B.push_back(j);}A[s/2].swap(B);A[s/2].push_back(i);};
  ins(r,seed);for(size_t i=0;ok&&i<local.size();i++){if(!local[i].live)continue;Bits a=local[i].a;int s=local[i].r;for(auto&o:ops){steps++;ins((s+o.r)%4,step(a,o));if(!ok)break;}}
  maxTrial=max(maxTrial,(int)local.size());if(!ok){failed++;rememberBad(r,seed);return false;}successful++;for(auto &R:A)for(int i:R)addGood(local[i].r,move(local[i].a));return true;
 };
 // Precompute all fork transitions between IDs from the M=2 path universe.
 int K=0;for(auto &n:nodes)for(int i:indices(n.a))K=max(K,i+1);vector<vector<int>> F(K*K);for(int i=0;i<K;i++)for(int j=i;j<K;j++){auto b=forked(ps[i],ps[j]);F[i*K+j]=b;if(i!=j)F[j*K+i]=b;}
 assert((int)ps.size()==N);
 auto forkGroup=[&](int i,int j){Bits b(W2);auto a=indices(groups[i].a),c=indices(groups[j].a);for(int p:a)for(int q:c)for(int h:F[p*K+q])b[h/64]|=1ull<<(h%64);return b;};
 // Hierarchical rectangle cover, using exact intersections.
 long long pairs=0,rectangles=0,represented=0;map<pair<int,int>,bool> memo;
 auto cert=[&](auto&&self,int i,int j)->bool{if(i>j)swap(i,j);if(!groups[i].k&&!groups[j].k)return true;auto key=make_pair(i,j);if(memo.count(key))return memo[key];rectangles++;auto b=forkGroup(i,j);int r=(groups[i].r+groups[j].r+2)%4;
  if(good(r,b)){memo[key]=true;return true;}
  int x=groups[i].members.size(),y=groups[j].members.size();if(x==1&&y==1){cerr<<"THETA FAIL fork("<<expr(groups[i].members[0])<<";"<<expr(groups[j].members[0])<<") states="<<card(b)<<" r="<<r<<"\n";return false;}
  if(x>=y){split(i);int l=groups[i].left,rr=groups[i].right;if(!self(self,l,j)||!self(self,rr,j))return false;}else{split(j);int l=groups[j].left,rr=groups[j].right;if(!self(self,i,l)||!self(self,i,rr))return false;}memo[key]=true;return true;
 };
 // Start with smallest groups for a strong initial closed basis.
 sort(tops.begin(),tops.end(),[&](int i,int j){return groups[i].members.size()<groups[j].members.size();});
 for(int i=0;i<(int)tops.size();i++){for(int j=i;j<(int)tops.size();j++){int a=tops[i],b=tops[j];if(!groups[a].k&&!groups[b].k)continue;if(!cert(cert,a,b))return 4;pairs++;represented+=int64_t(groups[a].members.size())*groups[b].members.size()*(i==j?1:2);}if(i%10==0)cerr<<"FORK i="<<i<<" groups="<<groups.size()<<" rect="<<rectangles<<" trials="<<trials<<" good="<<TA[0].size()+TA[1].size()<<" failed="<<failed<<" steps="<<steps<<"\n";}
 assert(represented==int64_t(total)*total-1);
 // Final closure over all retained good signatures.
 checks=0;for(auto&A:TA)for(int i:A){auto&t=T[i];assert(accepts(t.r,t.a));for(auto&o:ops){auto b=step(t.a,o);assert(containsGood((t.r+o.r)%4,b));checks++;}}
 // Recheck all leaf rectangles against the final good basis (memo skips internal covers).
 long long leaves=0;for(auto &kv:memo){int i=kv.first.first,j=kv.first.second;auto b=forkGroup(i,j);int r=(groups[i].r+groups[j].r+2)%4;if(containsGood(r,b))leaves++;else {assert(groups[i].left>=0||groups[j].left>=0);}}
 cerr<<"THETA DONE pairs="<<pairs<<" rectangles="<<rectangles<<" represented="<<represented<<" retained="<<TA[0].size()+TA[1].size()<<" closure="<<checks<<" leaves="<<leaves<<" trials="<<trials<<" failed="<<failed<<" maxtrial="<<maxTrial<<"\n";
}
