#include <array>
#include <vector>
#include <unordered_map>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <string>
#include <cassert>
#include <cstdint>
using namespace std; using H=array<int,8>;
int m;vector<pair<int,int>> gr;vector<H> hs,cs;
vector<int> cnt,touched,idx,ptr{0},val;
unordered_map<uint64_t,int> cm;
uint64_t enc(H a){uint64_t t=0;for(int z=0;z<m;z++)t=(t<<5)+a[z];return t;}
H canon(H a){for(auto [l,r]:gr)sort(a.begin()+l,a.begin()+r);return a;}
void comps(int k,int left,H&h,vector<H>&a){if(k==m-1){h[k]=left;if(canon(h)==h)a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
int orbit(const H&h){int ans=1;for(auto [l,r]:gr){int fact=1;for(int i=1;i<=r-l;i++)fact*=i;for(int i=l;i<r;){int j=i+1;while(j<r&&h[j]==h[i])j++;for(int k=1;k<=j-i;k++)fact/=k;i=j;}ans*=fact;}return ans;}
void nearc(int k,int left,int rem,int inc,const H&h,H&a){
 if(k==m-1){int d=left-h[k];if(left<0||d>inc||-d>rem)return;a[k]=left;int j=cm.at(enc(canon(a)));if(cnt[j]++==0)touched.push_back(j);return;}
 int rest=0;for(int j=k+1;j<m;j++)rest+=h[j];
 int lo=max({0,h[k]-rem,left-rest-inc}),hi=min({left,h[k]+inc,left-rest+rem});
 for(int x=lo;x<=hi;x++){a[k]=x;int d=x-h[k];nearc(k+1,left-x,rem-max(0,-d),inc-max(0,d),h,a);}
}
void writev(const string&name,const vector<int>&v){ofstream f(name,ios::binary);assert(f);f.write((char*)v.data(),v.size()*sizeof(int));assert(f);}
int main(int argc,char**argv){static_assert(sizeof(int)==4);assert(argc==4);m=stoi(argv[1]);string cuts=argv[2];int p=stoi(argv[3]);assert(m>=6&&m<=8&&p>=10&&p<=28&&p%2==0);string name="orbball_"+to_string(m)+"_"+cuts+"_"+to_string(p);int old=1;for(char c:cuts){int j=c-'0';assert(j>old&&j<m);gr.push_back({old,j});old=j;}gr.push_back({old,m});H h{},a{};comps(0,19,h,hs);comps(0,p,h,cs);for(int i=0;i<(int)cs.size();i++)cm.emplace(enc(cs[i]),i);cnt.resize(cs.size());int t=(p+10)/2;for(auto&h:hs){nearc(0,p,19-t,p-t,h,a);sort(touched.begin(),touched.end());for(int j:touched){idx.push_back(j);val.push_back(cnt[j]);cnt[j]=0;}touched.clear();ptr.push_back(idx.size());}vector<int> rhs;for(auto&c:cs)rhs.push_back(orbit(c));writev(name+".idx",idx);writev(name+".ptr",ptr);writev(name+".val",val);writev(name+".rhs",rhs);cerr<<name<<" hist "<<hs.size()<<" centers "<<cs.size()<<" nz "<<idx.size()<<'\n';}
