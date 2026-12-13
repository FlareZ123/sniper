// Exact orientation census for six triples on five vertices, and on six
// vertices with four supports through a fixed pair. No solver required.
#include <array>
#include <algorithm>
#include <vector>
#include <numeric>
#include <cstdint>
#include <iostream>
#include <set>
#include <map>
#include <cassert>
using namespace std;using U=uint64_t;using B=array<U,12>;using T=array<int,3>;
int pc(B a){int r=0;for(U x:a)r+=__builtin_popcountll(x);return r;}
B uni(B a,const B&b){for(int i=0;i<12;i++)a[i]|=b[i];return a;}
vector<T>E;vector<B>C;vector<vector<int>>groups;map<T,int>id;
void init(int n){E.clear();C.clear();groups.clear();id.clear();vector<vector<int>>L;vector<int>a(n);iota(a.begin(),a.end(),0);do{vector<int>p(n);for(int i=0;i<n;i++)p[a[i]]=i;L.push_back(p);}while(next_permutation(a.begin(),a.end()));
 for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)for(int z=y+1;z<n;z++){T t={x,y,z};groups.push_back({});do{int e=E.size();groups.back().push_back(e);E.push_back(t);id[t]=e;B h={};for(int j=0;j<(int)L.size();j++){auto&p=L[j];if(p[t[0]]<p[t[1]]&&p[t[1]]<p[t[2]])h[j/64]|=1ull<<(j%64);}assert(pc(h)==(int)L.size()/6);C.push_back(h);}while(next_permutation(t.begin(),t.end()));}}
vector<int>pick;set<U>expected,observed;long long leaves;int maxhit;
U code(vector<int>v){sort(v.begin(),v.end());U z=0;for(int e:v){assert(e<64);z=(z<<6)|e;}return z;}
void core5rec(int i,int left,B H){if(left==0){leaves++;int d=pc(H);maxhit=max(maxhit,d);if(d>=100){U z=code(pick);assert(expected.count(z));observed.insert(z);}return;}for(int j=i;j<=(int)groups.size()-left;j++)for(int e:groups[j]){pick.push_back(e);core5rec(j+1,left-1,uni(H,C[e]));pick.pop_back();}}
void core5(){init(5);vector<vector<int>>reps={{0,7,14,23,28,38},{0,7,14,23,35,38},{0,7,14,29,33,38},{0,7,14,33,38,59},{0,7,17,32,38,43}};array<int,5>p={0,1,2,3,4};do{for(auto&a:reps)for(int rev=0;rev<2;rev++){vector<int>b;for(int e:a){T t=E[e];if(rev)reverse(t.begin(),t.end());for(int&v:t)v=p[v];b.push_back(id.at(t));}expected.insert(code(b));}}while(next_permutation(p.begin(),p.end()));assert(expected.size()==1200);leaves=0;maxhit=0;core5rec(0,6,B{});assert(leaves==9797760&&maxhit==101&&observed==expected);cout<<"core5: "<<leaves<<" families; max "<<maxhit<<"; "<<observed.size()<<" qualifying in five orbits\n";}
vector<int>mandatory,other;
void tailrec(int i,int left,B H){if(left==0){leaves++;maxhit=max(maxhit,pc(H));return;}for(int j=i;j<=(int)other.size()-left;j++)for(int e:groups[other[j]])tailrec(j+1,left-1,uni(H,C[e]));}
void mandrec(int i,B H){if(i==4){tailrec(0,2,H);return;}for(int e:groups[mandatory[i]])mandrec(i+1,uni(H,C[e]));}
void core6(){init(6);for(int j=0;j<(int)groups.size();j++){T t=E[groups[j][0]];((t[0]==0&&t[1]==1)?mandatory:other).push_back(j);}assert(mandatory.size()==4&&other.size()==16);leaves=0;maxhit=0;mandrec(0,B{});assert(leaves==5598720&&maxhit<600);cout<<"core6: "<<leaves<<" families; maximum coverage "<<maxhit<<"/720 (<600)\n";}
int main(){core5();core6();}
