// Agent 2: exact all-word disjoint (1,1) double-free interfaces.
// g++ -O3 -std=c++17 double-free-interface-check.cpp -o double-free-check
// Run in directory containing profiles.txt: ./double-free-check F M H mode
// mode 3: weighted bounded charge, either color; 5: unweighted qualifying; 6: full mixed buffer.
// Exploratory modes: 0 exact signs, 1 arbitrary color scalar, 2 arbitrary color bounded, 4 length.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using P=array<int,7>;using Root=array<int,5>;using Bits=vector<uint64_t>;
struct PH{size_t operator()(const P&p)const{size_t h=0;for(int a:p)h=h*131+a;return h;}};
vector<P> ps;unordered_map<P,int,PH> ids;vector<vector<Root>> fs;vector<int> rs;
int F=1,M=4,H=8,W,mode=1;int weights[16]={1,0,1,1,1,1,1,2,2,2,1,1,1,2,2,2};
int sig(int c){return 1-2*c;}
int id(P a){for(int j=3;j<7;j++)if(abs(a[j])>M)return -1;auto [i,ok]=ids.emplace(a,ps.size());if(ok)ps.push_back(a);return i->second;}
void push(vector<int>&a,P p){int i=id(p);if(i>=0)a.push_back(i);}
vector<array<vector<int>,16>> edges;vector<array<Bits,16>> masks;
Bits bits(const vector<int>&a){Bits b(W);for(int i:a)b[i/64]|=1ull<<(i%64);return b;}
bool subset(const Bits&a,const Bits&b){for(int i=0;i<W;i++)if(a[i]&~b[i])return false;return true;}
bool hits(const Bits&a,const Bits&b){for(int i=0;i<W;i++)if(a[i]&b[i])return true;return false;}
int card(const Bits&a){int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
Bits step(const Bits&a,int i){Bits b(W);for(int j=0;j<W;j++)for(uint64_t x=a[j];x;x&=x-1){const auto&v=masks[j*64+__builtin_ctzll(x)][i];for(int k=0;k<W;k++)b[k]|=v[k];}return b;}
struct Node{int r,h,p,i,sz;Bits b;bool live=true;};vector<Node> nodes;vector<vector<vector<int>>> anti;vector<Bits> target[2];
bool pred(int r,const Bits&b){for(auto&a:target[r/2])if(!hits(a,b))return false;return true;}
string expr(int i){if(nodes[i].p<0)return "";return expr(nodes[i].p)+" "+to_string(nodes[i].i);}
void ins(int r,int h,int p,int i,Bits b){auto&A=anti[h][r/2];int sz=card(b);for(int z:A)if(nodes[z].sz<=sz&&subset(nodes[z].b,b))return;
 int z=nodes.size();nodes.push_back({r,h,p,i,sz,move(b),true});if(h==H&&!pred(r,nodes[z].b)){cerr<<"FAIL r="<<r<<" H="<<H<<" expr="<<expr(z)<<" n="<<nodes.size()<<"\n";exit(2);}vector<int>B;for(int v:A){if(sz<=nodes[v].sz&&subset(nodes[z].b,nodes[v].b))nodes[v].live=false;else B.push_back(v);}A.swap(B);A.push_back(z);
}
int main(int argc,char**argv){if(argc>1)F=stoi(argv[1]);if(argc>2)M=stoi(argv[2]);if(argc>3)H=stoi(argv[3]);if(argc>4)mode=stoi(argv[4]);if(mode==4)for(int &x:weights)x=1; if(mode==5)for(int &x:weights)x=min(1,x);ifstream in("profiles.txt");string line;while(getline(in,line)){istringstream ss(line);int r;ss>>r;rs.push_back(r);string s;vector<Root>f;while(ss>>s){replace(s.begin(),s.end(),',',' ');istringstream t(s);Root q;for(auto &x:q)t>>x;if(q[0]<5)f.push_back(q);}fs.push_back(f);}assert(fs.size()==16);
 id({0,0,0,0,0,0,0});for(size_t j=0;j<ps.size();j++){P a=ps[j];int c=a[0],f=a[1],l=a[2];array<vector<int>,16> row;
 for(int i=0;i<16;i++)for(auto q:fs[i]){int p=q[0];if(l+1<=4&&(f||l+1<F)){P g=a;g[2]++;for(int h=0;h<4;h++)g[h+3]+=sig(1-c)*(q[h+1]+(h==p-1));push(row[i],g);}for(int s=0;s<2;s++){int t=l+1+(s==c?p:0),u=1+(s!=c?p:0);if((f?t>5:t!=F)||u>4)continue;P g=a;g[0]=1-c;g[1]=f?f:t;g[2]=u;for(int h=0;h<4;h++)g[h+3]+=sig(s)*q[h+1]+(f&&h==t-2?sig(c):0);push(row[i],g);}}
 for(auto&v:row){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}edges.push_back(move(row));}
 W=(ps.size()+63)/64;for(auto&r:edges){array<Bits,16> x;for(int i=0;i<16;i++)x[i]=bits(r[i]);masks.push_back(move(x));}edges.clear();
 int U[4]={0,2,0,-1},Wv[4]={1,1,0,-1},d1[4]={-1,1,1,-1},d2[4]={-1,2,-1,0};
 if(mode==6){ for(int r:{0,2}){for(int t=-2;t<=2;t++){if((t&1)!=(r==0))continue;for(int b=-1;b<=1;b++)for(int g=-1;g<=1;g++){if(abs(b)+abs(g)>1||(abs(t)==2&&(b||g)))continue;P p={1,F,1,0,0,0,0};for(int h=0;h<4;h++)p[h+3]=U[h]-(h==F-1)-U[h]+(h==0)+t*Wv[h]+b*d1[h]+g*d2[h];auto z=ids.find(p);if(z==ids.end()){cerr<<"missing t,b,g="<<t<<","<<b<<","<<g<<"\n";exit(3);}target[r/2].push_back(bits({z->second}));}}}}
 else{ for(int r:{0,2})for(int c:{0,1}){vector<int>a;for(int t=-2;t<=2;t++){if((t&1)!=(r==0))continue;if(mode<2&&abs(t)>1)continue;for(int b=-1;b<=1;b++)for(int g=-1;g<=1;g++){if(mode<2&&(b||g))continue;P p={c,F,1,0,0,0,0};for(int h=0;h<4;h++)p[h+3]=U[h]-(h==F-1)+sig(c)*(U[h]-(h==0))+t*Wv[h]+b*d1[h]+g*d2[h];auto z=ids.find(p);if(z==ids.end()){if(mode==0){cerr<<"missing c,t="<<c<<","<<t<<"\n";exit(3);}continue;}if(mode==0)target[r/2].push_back(bits({z->second}));else a.push_back(z->second);}}if(mode!=0){if(a.empty()){cerr<<"empty target "<<r<<","<<c<<"\n";exit(3);}if(mode<3)target[r/2].push_back(bits(a));else if(target[r/2].empty())target[r/2].push_back(bits(a));else{auto b=bits(a);for(int k=0;k<W;k++)target[r/2][0][k]|=b[k];}}}}
 cerr<<"states="<<ps.size()<<" F="<<F<<" H="<<H<<" M="<<M<<" mode="<<mode<<"\n";anti.resize(H+1,vector<vector<int>>(2));ins(0,0,-1,-1,bits({0}));long long checks=0;
 for(size_t j=0;j<nodes.size();j++){if(!nodes[j].live)continue;int r=nodes[j].r,h=nodes[j].h;Bits a=nodes[j].b;for(int i=0;i<16;i++){ins((r+1+rs[i])%4,min(H,h+weights[i]),j,i,step(a,i));checks++;}if(j%1000==0)cerr<<"j="<<j<<" n="<<nodes.size()<<" checks="<<checks<<"\n";}
 int retained=0,terminal=0;long long closure=0;for(int h=0;h<=H;h++)for(int r:{0,2})for(int j:anti[h][r/2]){auto&n=nodes[j];retained++;if(h==H){terminal++;assert(pred(r,n.b));}for(int i=0;i<16;i++){auto b=step(n.b,i);bool ok=false;for(int z:anti[min(H,h+weights[i])][(r+1+rs[i])%4/2])if(subset(nodes[z].b,b)){ok=true;break;}assert(ok);closure++;}}
 assert(subset(nodes[anti[0][0][0]].b,bits({0})));cout<<"retained="<<retained<<" terminal="<<terminal<<" checks="<<checks<<" closure="<<closure<<"\n";
}
