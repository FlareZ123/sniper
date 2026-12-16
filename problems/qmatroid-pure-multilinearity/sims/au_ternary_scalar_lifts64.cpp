#define main field_main
#include "au_balanced_ternary64.cpp"
#undef main
#include <bitset>
#include <cstring>
#include <fstream>
#include <map>
// Classify all F3-linear maps H:K->K with H(z)/z outside a given 4-space W.
// First image normalized mod W by subtracting a scalar map in W.
using BS=bitset<K>;
struct Solver {
 vector<int> W; vector<int> complement; vector<int> points[6];
 vector<BS> forb[6]; vector<int> images; vector<int> coeff;
 uint64_t nodes[7]={};uint64_t leaves=0,scalar=0,hlinear=0;
 vector<array<int,6>> outputs;
 Solver(vector<int> w):W(w){assert(w.size()==81||w.size()==27);vector<bool>seen(K);for(int x=0;x<K;x++)if(!seen[x]){complement.push_back(x);for(int y:W)seen[add(x,y)]=true;}
  for(int j=0;j<6;j++){int n=pw[j];points[j].resize(n);forb[j].resize(n*K);for(int z=0;z<n;z++){int a=pw[j]+z;for(int y=0;y<K;y++){auto &f=forb[j][z*K+y];for(int w:W)f.set(sub(mul(a,w),y));}}}
 }
 void dfs(int j,const vector<int>& img){nodes[j]++;if(j==6){array<int,6> a;copy(coeff.begin(),coeff.end(),a.begin());outputs.push_back(a);leaves++;bool sca=true,hl=true;for(int i=1;i<6;i++)if(a[i]!=mul(a[0],pw[i]))sca=false;
 // H-linearity (relative F27): check multiplication by a fixed generator of F27.
 int g=0;for(int i=3;i<K;i++)if(powf(i,27)==i){g=i;break;}for(int i=0;i<6;i++)if(img[mul(g,pw[i])]!=mul(g,a[i]))hl=false;
 scalar+=sca;hlinear+=hl;return;}
 BS b;b.set();int n=pw[j];for(int z=0;z<n;z++){b &= ~forb[j][z*K+img[z]];if(b.none())return;}
 if(j==0){BS mask;for(int x:complement)mask.set(x);b &=mask;}
 for(int x=b._Find_first();x<K;x=b._Find_next(x)){coeff.push_back(x);vector<int> next(3*n);for(int z=0;z<n;z++){next[z]=img[z];next[n+z]=add(img[z],x);next[2*n+z]=add(img[z],ng[x]);}dfs(j+1,next);coeff.pop_back();}
 }
 void run(){dfs(0,{0});}
};
vector<int> canonN(const vector<int>&s){vector<int>best;for(int x:s)if(x){vector<int>v;for(int y:s)v.push_back(mul(iv[x],y));sort(v.begin(),v.end());if(best.empty()||v<best)best=v;}return best;}
vector<int> orthog(const vector<int>&s){vector<int>out;for(int z=0;z<K;z++){bool ok=true;for(int x:s)if(tr(mul(x,z))){ok=false;break;}if(ok)out.push_back(z);}return out;}
vector<vector<int>> orbit4(){set<vector<int>>all;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int p[2]={i,j};vector<pair<int,int>>pos;for(int r=0;r<2;r++)for(int c=p[r]+1;c<6;c++)if(c!=i&&c!=j)pos.push_back({r,c});for(int z=0;z<pw[pos.size()];z++){vector<int>b={pw[i],pw[j]};for(int a=0;a<(int)pos.size();a++)b[pos[a].first]+=(z/pw[a]%3)*pw[pos[a].second];all.insert(canonN(span(b)));}}vector<vector<int>> ret;for(const auto&s:all)ret.push_back(canonN(orthog(s)));sort(ret.begin(),ret.end());return ret;}
#ifndef AU64_SCALAR_LIBRARY
int main(int argc,char**argv){init();auto W=orbit4();cout<<"four-space orbits="<<W.size()<<endl;int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):W.size();for(int i=first;i<last;i++){auto start=chrono::steady_clock::now();Solver S(W[i]);S.run();cout<<"orbit "<<i<<" W=";for(int x:W[i])cout<<x<<",";cout<<" leaves="<<S.leaves<<" scalar="<<S.scalar<<" F27="<<S.hlinear<<" nodes=";for(auto x:S.nodes)cout<<x<<",";cout<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 string out=string(argc>3?argv[3]:".")+"/scalar-lift-orbit-"+to_string(i)+".txt";ofstream f(out);for(auto a:S.outputs){for(int x:a)f<<x<<" ";f<<"\n";}}}

#endif
