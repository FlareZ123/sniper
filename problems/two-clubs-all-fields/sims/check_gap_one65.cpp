#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint16_t;
using Space=vector<U>;
struct Field {
  int m,n,mod; vector<U> exp,log; vector<vector<U>> mul;
  Field(int m_, int mod_):m(m_),n(1<<m),mod(mod_),exp(2*(n-1)),log(n),mul(n,vector<U>(n)) {
    vector<bool> seen(n); int x=1;for(int i=0;i<n-1;i++){assert(x>0 && x<n && !seen[x]);seen[x]=true;exp[i]=exp[i+n-1]=x;log[x]=i;x<<=1;if(x&n)x^=mod;}assert(x==1);
    for(int a=1;a<n;a++)for(int b=1;b<n;b++)mul[a][b]=exp[log[a]+log[b]];
  }
  U div(U a,U b)const {assert(b);return a?exp[log[a]+(n-1)-log[b]]:0;}
  Space scale(Space const& s,U a)const{Space t;for(U b:s)t.push_back(mul[a][b]);sort(t.begin(),t.end());return t;}
};
vector<U> span(Space const& b){vector<U>s{0};for(U x:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^x);}sort(s.begin(),s.end());return s;}
Space basis(Space const&s){Space b;vector<U> t{0};for(U x:s)if(find(t.begin(),t.end(),x)==t.end()){b.push_back(x);int n=t.size();for(int i=0;i<n;i++)t.push_back(t[i]^x);}return b;}
struct SpaceHash{size_t operator()(Space const&s)const{size_t h=0x9e3779b97f4a7c15ULL;for(U x:s)h^=hash<U>{}(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct Info {Space s,b; vector<uint64_t> ratio;};
Info info(Field const&f,Space s){auto b=basis(s);vector<uint64_t> ratio((f.n+63)/64);for(auto x:s)if(x)for(auto y:s)if(y){U z=f.div(x,y);ratio[z/64]|=1ULL<<(z%64);}return{move(s),move(b),move(ratio)};}
bool ratioCovers(Info const&v,Info const&t){for(size_t i=0;i<v.ratio.size();i++)if(v.ratio[i]&~t.ratio[i])return false;return true;}
// All normalized d-spaces containing 1, using RREF on the even-coordinate hyperplane.
void genRec(Field const&f,int d,Space & b,int pivot, vector<Space>&s){if(d==0){s.push_back(span(b));return;}for(int p=pivot;p<f.m;p++){if(f.m-p<d)break; // pivot is highest nonzero bit of current row, so choose increasing pivots
  // Easier: choose one pivot set, fill only smaller nonpivot bits later.
}}
void pivotRec(Field const& f,int d,vector<int>& piv,int next,vector<Space>&out){
 if(d){for(int i=next;i<=f.m-d;i++){piv.push_back(i);pivotRec(f,d-1,piv,i+1,out);piv.pop_back();}return;}
 vector<pair<int,int>> free; Space b{1}; for(int i=0;i<(int)piv.size();i++){b.push_back(1<<piv[i]);for(int j=1;j<piv[i];j++)if(find(piv.begin(),piv.end(),j)==piv.end())free.push_back({i+1,j});}
 int nf=free.size(); assert(nf<31); for(unsigned mask=0;mask<(1U<<nf);mask++){Space t=b;for(int k=0;k<nf;k++)if((mask>>k)&1)t[free[k].first]|=1<<free[k].second;out.push_back(span(t));}
}
vector<Info> normalizedOrbits(Field const& f,int d){vector<Space> all;vector<int> piv;pivotRec(f,d-1,piv,1,all);sort(all.begin(),all.end());unordered_set<Space,SpaceHash> seen;vector<Info> out;for(auto const& s:all){if(seen.count(s))continue;for(U x:s)if(x)seen.insert(f.scale(s,f.div(1,x)));out.push_back(info(f,s));}cerr<<"d="<<d<<" normalized="<<all.size()<<" orbits="<<out.size()<<" seen="<<seen.size()<<"\n";assert(seen.size()==all.size());return out;}
vector<int> rankOne(){set<int>s{0};for(int u=1;u<16;u++)for(int v=1;v<8;v++){int z=0;for(int i=0;i<4;i++)if((u>>i)&1)z|=v<<(3*i);s.insert(z);}return vector<int>(s.begin(),s.end());}
struct Check {int witness,dim;};
Check check(Field const&f,Space const&v,Space const&t,vector<int>const&rank1){array<int,12>b{};int r=0;for(int k=0;k<f.m;k++){int z=0;for(int i=0;i<4;i++)for(int j=0;j<3;j++)z|=((f.mul[t[i]][v[j]]>>k)&1)<<(3*i+j);for(int l=11;l>=0;l--)if((z>>l)&1){if(b[l])z^=b[l];else{b[l]=z;r++;break;}}}if(r==12)return{-1,r};int total=1<<(12-r);if(total>106){ // still compute witness below
 }
 auto red=[&](int z){for(int l=11;l>=0;l--)if(b[l]&&((z>>l)&1))z^=b[l];return z;};
 bitset<4096> covered;int c=0;for(int z:rank1){z=red(z);if(!covered[z]){covered[z]=true;if(++c==total)return{-1,r};}}for(int z=0;z<4096;z++)if(!covered[z]&&red(z)==z)return{z,r};abort();}
int main(int argc,char**argv){int m=argc>1?stoi(argv[1]):8;int mod=argc>2?stoi(argv[2]):(m==8?285:(m==9?529:(m==10?1033:131)));Field f(m,mod);auto vs=normalizedOrbits(f,3),ts=normalizedOrbits(f,4);auto r1=rankOne();vector<int> counts(13);long long candidates=0;int fail=0,passed=0;ofstream out("/tmp/near65-m"+to_string(m)+".tsv");for(int k=0;k<(int)vs.size();k++){auto &v=vs[k];int w=-1,dim=-1;Space tb;for(auto&t:ts){if(!ratioCovers(v,t))continue;candidates++;auto c=check(f,v.b,t.b,r1);if(c.witness>=0){w=c.witness;dim=c.dim;tb=t.b;break;}}
 if(w<0){fail++;cerr<<"FAIL ";for(auto x:v.b)cerr<<x<<",";cerr<<"\n";}
 else{counts[dim]++;passed++;for(auto x:v.b)out<<x<<"\t";for(auto x:tb)out<<x<<"\t";out<<w<<"\t"<<dim<<"\n";}
 if((k+1)%100==0)cerr<<"processed="<<k+1<<" pass="<<passed<<" fail="<<fail<<" pairs="<<candidates<<"\n";
 }cout<<"m="<<m<<" passed="<<passed<<" failed="<<fail<<" ratio-compatible examined="<<candidates<<"\n";for(int d=0;d<=12;d++)if(counts[d])cout<<"dim="<<d<<" count="<<counts[d]<<"\n";
}
