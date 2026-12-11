#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using H=array<int,8>;
int m, s, nr;
vector<pair<int,int>> gr;
vector<H> hs, centers;
unordered_map<uint64_t,int> wm;
unordered_map<uint64_t,vector<int>> types;
vector<int> cnt,touched;
uint64_t enc(const H&h){uint64_t u=0;for(int z=0;z<m;z++)u=(u<<5)+h[z];return u;}
H canon(H h){for(auto [l,r]:gr)sort(h.begin()+l,h.begin()+r);return h;}
void comps(int k,int left,H&h,vector<H>&a){if(k==m-1){h[k]=left;if(canon(h)==h)a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
int orbit(const H&h){int ans=1;for(auto [l,r]:gr){int fact=1;for(int i=1;i<=r-l;i++)fact*=i;for(int i=l;i<r;){int j=i+1;while(j<r&&h[j]==h[i])j++;for(int k=1;k<=j-i;k++)fact/=k;i=j;}ans*=fact;}return ans;}
void sub(int k,int left,const H&h,H&w){
 if(k==m-1){if(left>h[k])return;w[k]=left;H p{};for(int z=0;z<m;z++)p[z]=h[z]-w[z];sort(p.begin()+1,p.begin()+m);auto it=types.find(enc(p));if(it==types.end())return;int i=wm.at(enc(canon(w)));for(int j:it->second){int row=j*centers.size()+i;if(cnt[row]++==0)touched.push_back(row);}return;}
 int rest=0;for(int j=k+1;j<m;j++)rest+=h[j];for(int x=max(0,left-rest);x<=min(left,h[k]);x++){w[k]=x;sub(k+1,left-x,h,w);}
}
void writev(const string&name,const vector<int>&v){ofstream f(name,ios::binary);assert(f);f.write((char*)v.data(),v.size()*sizeof(int));assert(f);}
int main(int argc,char**argv){static_assert(sizeof(int)==4);assert(argc==4);m=stoi(argv[1]);string cuts=argv[2];s=stoi(argv[3]);assert(m>=6&&m<=8&&s>=0&&s<=10);int old=1;for(char c:cuts){int j=c-'0';assert(j>old&&j<m);gr.push_back({old,j});old=j;}gr.push_back({old,m});H h{},w{};comps(0,19,h,hs);comps(0,s,w,centers);for(int i=0;i<(int)centers.size();i++)wm.emplace(enc(centers[i]),i);string name="orb_"+to_string(m)+"_"+cuts+"_"+to_string(s);ifstream f("types_"+to_string(m)+"_"+to_string(s)+".txt");int nv,nc;f>>nv>>nc;assert(f&&nv>0&&nc>0);vector<vector<H>> cl(nc);for(int i=0;i<nv;i++){H p{};for(int z=0;z<m;z++)f>>p[z];int k;f>>k;assert(k>0);vector<int> v(k);for(int &j:v){f>>j;assert(0<=j&&j<nc);cl[j].push_back(p);}assert(f&&types.emplace(enc(p),v).second);int sum=0;for(int z=0;z<m;z++)sum+=p[z];assert(sum==19-s&&is_sorted(p.begin()+1,p.begin()+m));}
 // Recheck every anticode directly using the layer bound. Completeness of clique generation is unnecessary.
 for(auto&c:cl){assert(!c.empty());for(auto&p:c)for(auto&q:c){int v=min(p[0],q[0]);for(int l=1;l<=19;l++){int a=0,b=0;for(int z=1;z<m;z++){a+=p[z]>=l;b+=q[z]>=l;}v+=max(0,a+b-(m-1));}assert(s+v>=10);}}
 nr=nc*centers.size();cnt.resize(nr);vector<int> idx,ptr{0},val,rhs;for(int j=0;j<nc;j++)for(auto&w:centers)rhs.push_back(orbit(w));
 for(auto&h:hs){sub(0,s,h,w);sort(touched.begin(),touched.end());for(int j:touched){idx.push_back(j);val.push_back(cnt[j]);cnt[j]=0;}touched.clear();ptr.push_back(idx.size());}
 writev(name+".idx",idx);writev(name+".ptr",ptr);writev(name+".val",val);writev(name+".rhs",rhs);cerr<<name<<" H "<<hs.size()<<" W "<<centers.size()<<" cliques "<<nc<<" nz "<<idx.size()<<'\n';
}
