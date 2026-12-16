// Agent 2: mixed endpoint scalar palette. Arguments: cap, bmax, threshold, mode (0 length, 1 qualifying, 2 weighted).
// Run from block4-certificate with profiles.txt. Exact subset-antichain proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <map>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using P=array<int,7>; using Root=array<int,5>; using Bits=vector<uint64_t>;
struct PH {size_t operator()(const P&p) const {size_t x=0;for(int a:p)x=x*131+a;return x;}};
vector<P> ps;unordered_map<P,int,PH> ids;vector<int> rs,pr;vector<vector<Root>> fs;vector<vector<int>> prim;
int sg(int c){return 1-2*c;}
int id(P p){
 if(p[2]==0){if(p[0]!=0||p[1]<0||p[1]>3)return -1;}
 else if(p[0]<0||p[0]>1||p[1]<1||p[1]>4||p[2]<1||p[2]>4)return -1;
 int sum=0;for(int j=0;j<4;j++){if(abs(p[3+j])>3)return -1;sum+=(j+2)*p[3+j];}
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
struct Op{vector<vector<int>> delta;vector<Bits> masks;};vector<Op> ops(16);
int W,H=4; int weights[16]={1,0,1,1,1,1,1,2,2,2,1,1,1,2,2,2}; vector<Bits> targets[2]; vector<string> names[2];
Bits bits(const vector<int>&a,int W){Bits b(W);for(int i:a)b[i/64]|=1ull<<(i%64);return b;}
bool subset(const Bits&a,const Bits&b){for(int i=0;i<(int)a.size();i++)if(a[i]&~b[i])return false;return true;}
int card(const Bits&a){int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
Bits step(const Bits&a,const Op&o){Bits b(a.size());for(int j=0;j<(int)a.size();j++)for(uint64_t x=a[j];x;x&=x-1){const auto&v=o.masks[64*j+__builtin_ctzll(x)];for(int k=0;k<(int)b.size();k++)b[k]|=v[k];}return b;}
struct Node{int r,k;Bits a;int parent,op,sz;bool live=true;};vector<Node> nodes;vector<vector<vector<int>>> anti;
bool hits(const Bits&a,const Bits&b){for(int i=0;i<W;i++)if(a[i]&b[i])return true;return false;}
string expr(int i){if(nodes[i].parent<0)return "";return expr(nodes[i].parent)+" "+to_string(nodes[i].op);}
void insert(int r,int k,Bits a,int parent,int op){auto &A=anti[r/2][k];int sz=card(a);for(int i:A)if(nodes[i].sz<=sz&&subset(nodes[i].a,a))return;int i=nodes.size();nodes.push_back({r,k,move(a),parent,op,sz,true});vector<int>B;for(int j:A){if(sz<=nodes[j].sz&&subset(nodes[i].a,nodes[j].a))nodes[j].live=false;else B.push_back(j);}A.swap(B);A.push_back(i);}
int main(int argc,char**argv){int cap=argc>1?stoi(argv[1]):6;int bmax=argc>2?stoi(argv[2]):3;if(argc>3)H=stoi(argv[3]);int score=argc>4?stoi(argv[4]):0;if(score==0)for(int &x:weights)x=1;else if(score==1)for(int &x:weights)x=min(1,x);
ifstream in("profiles.txt");string line;while(getline(in,line)){istringstream ss(line);int r;ss>>r;rs.push_back(r);string s;vector<Root>f;while(ss>>s){replace(s.begin(),s.end(),',',' ');istringstream t(s);Root q;for(auto &x:q)t>>x;f.push_back(q);}sort(f.begin(),f.end());fs.push_back(f);}assert(fs.size()==16);
 int E=id({0,0,0,0,0,0,0});for(int i=0;i<16;i++){prim.push_back(atom(i));pr.push_back((rs[i]+1)%4);}
 for(size_t i=0;i<ps.size();i++){P a=ps[i];for(int j=0;j<16;j++){vector<int> out;for(int z:prim[j]){auto v=splice(a,ps[z]);out.insert(out.end(),v.begin(),v.end());}uniq(out);ops[j].delta.push_back(move(out));}}
 W=(ps.size()+63)/64;for(auto &o:ops){for(auto &a:o.delta)o.masks.push_back(bits(a,W));o.delta.clear();}
 int w[4]={1,1,0,-1};int Pbase[5][4]={{0,0,0,0},{-1,1,0,0},{1,0,0,0},{0,1,0,0},{-1,2,0,0}};
 for(int bl=1;bl<=bmax;bl++)for(int br=bl;br<=bmax;br++){
 vector<int> m[7];
 for(int j=0;j<(int)ps.size();j++){P p=ps[j];if(p[0]!=1||!p[2])continue;int e[9]={};for(int h=0;h<4;h++)e[h]=p[3+h]-Pbase[bl][h]+Pbase[br][h];if(p[1]+bl>cap||p[2]+br>cap)continue;e[p[1]+bl-2]++;e[p[2]+br-2]--;bool good=true;for(int h=4;h<cap-1;h++)if(e[h])good=false;if(!good)continue;int sum=0,t=0;for(int h=0;h<4;h++){sum+=(h+2)*e[h];t+=e[h];}assert(sum==0);if(abs(t)>3)continue;for(int h=0;h<4;h++)if(e[h]!=t*w[h])good=false;if(good)m[t+3].push_back(j);}
 auto add=[&](int r,int t){auto&a=m[t+3];string name="b="+to_string(bl)+","+to_string(br)+" t="+to_string(t);if(a.empty()){cerr<<"empty target "<<name<<"\n";exit(3);}targets[r/2].push_back(bits(a,W));names[r/2].push_back(name);};
 for(int r:{0,2}){bool odd=(r==0)^((bl==1)^(br==1));if(odd){add(r,-1);add(r,1);}else add(r,0);}
 }
 anti.resize(2,vector<vector<int>>(H+1));cerr<<"states="<<ps.size()<<" cap="<<cap<<" bmax="<<bmax<<" H="<<H<<" score="<<score<<"\n";insert(0,0,bits({E},W),-1,-1);long long checked=0;for(size_t i=0;i<nodes.size();i++){if(!nodes[i].live)continue;int r=nodes[i].r,k=nodes[i].k;Bits a=nodes[i].a;for(int j=0;j<16;j++){int kk=min(H,k+weights[j]);insert((r+pr[j])%4,kk,step(a,ops[j]),i,j);checked++;}if(i%1000==0)cerr<<"i="<<i<<" n="<<nodes.size()<<" checks="<<checked<<"\n";}
 map<string,pair<int,string>> fail;long long closure=0;int retained=0,good=0;for(auto &R:anti)for(auto &A:R)for(int i:A){auto &n=nodes[i];retained++;if(n.k==H){string miss;for(int j=0;j<(int)targets[n.r/2].size();j++)if(!hits(n.a,targets[n.r/2][j]))miss+=names[n.r/2][j]+";";if(!miss.empty()){auto &v=fail[to_string(n.r)+":"+miss];v.first++;if(v.second.empty())v.second=expr(i);}else good++;}for(int j=0;j<16;j++){auto b=step(n.a,ops[j]);int kk=min(H,n.k+weights[j]);bool ok=false;for(int z:anti[((n.r+pr[j])%4)/2][kk])if(subset(nodes[z].a,b)){ok=true;break;}assert(ok);closure++;}}
 for(auto&[m,v]:fail)cout<<m<<" count="<<v.first<<" example="<<v.second<<"\n";bool seed=false;for(int z:anti[0][0])if(subset(nodes[z].a,bits({E},W)))seed=true;assert(seed);cout<<"retained="<<retained<<" good="<<good<<" nodes="<<nodes.size()<<" checks="<<checked<<" closure="<<closure<<"\n";}
