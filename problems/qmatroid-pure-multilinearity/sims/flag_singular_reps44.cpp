#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <map>
#include <set>
#include <string>
using namespace std;
using U=uint16_t;
U ker[65536],leftker[65536];int rankof[65536];
int mul(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&4)a^=7;}return c;}
int act(U m,int x){int y=0;for(int j=0;j<4;j++)if(x>>j&1)y^=(m>>(4*j))&15;return y;}
U tr(U m){U r=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(m>>(4*i+j)&1)r|=1<<(4*j+i);return r;}
U make(int i,int h){int a=i==4?0:1,b=i==4?1:i;U r=0;for(int j=0;j<4;j++){int u=(1<<j)&3,v=(1<<j)>>2;int z=mul(a,v)^mul(b,u);if(h>=3)z=mul(z,z);z=mul(z,h%3+1);r|=(mul(a,z)^(mul(b,z)<<2))<<(4*j);}return r;}
U mm(U a,U b){U m=0;for(int j=0;j<4;j++)m|=act(a,(b>>(4*j))&15)<<(4*j);return m;}
U inv(U m){U r=0;for(int j=0;j<4;j++)for(int x=1;x<16;x++)if(act(m,x)==(1<<j))r|=x<<(4*j);return r;}
bool isfield(vector<U> t){U m=inv(t[1]);for(U &a:t)a=mm(m,a);for(U a:t)for(U b:t)if(find(t.begin(),t.end(),mm(a,b))==t.end())return false;return true;}
vector<U> subspace(const vector<U>& bas){vector<U> s{0};for(U v:bas){int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^v);}sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());return s;}
bool check(const vector<U>& s,const set<U>& special,U &k,U &l){k=l=0;for(U v:s)if(v){int r=rankof[v];if(r<2||((r==2)!=special.count(v))||(k&ker[v])||(l&leftker[v]))return false;k|=ker[v];l|=leftker[v];}return true;}
long long cases=0,baseok=0,nodes[6]={},found=0;set<vector<U>> codes;map<int,long long> dims;
void extend(vector<U> const&s,set<U> const&special,U k,U l){int dim=__builtin_ctz(s.size());nodes[dim]++;if(dim==5){assert(k==65534&&l==65534);found++;codes.insert(s);return;}for(unsigned m=1;m<65536;m++){if(binary_search(s.begin(),s.end(),m))continue;if(rankof[m]<3 || (ker[m]&k) || (leftker[m]&l))continue;bool good=true;U nk=k,nl=l;for(U v:s){U x=m^v;if(x<m||rankof[x]<3||(nk&ker[x])||(nl&leftker[x])){good=false;break;}nk|=ker[x];nl|=leftker[x];}if(!good)continue;vector<U> t=s;for(U v:s)t.push_back(v^m);sort(t.begin(),t.end());extend(t,special,nk,nl);}}
int main(int argc,char**argv){for(int m=0;m<65536;m++){for(int x=1;x<16;x++){if(!act(m,x))ker[m]|=1<<x;if(!act(tr(m),x))leftker[m]|=1<<x;}rankof[m]=4-__builtin_ctz(1+__builtin_popcount(ker[m]));}for(int k=3;k<=5;k++){if(argc>1&&k!=atoi(argv[1]))continue;cases=baseok=found=0;fill(nodes,nodes+6,0);dims.clear();codes.clear();int lim=1;for(int j=0;j<k;j++)lim*=6;for(int t=0;t<lim;t++){int z=t;vector<U> bas;set<U> special;for(int i=0;i<k;i++){U m=make(i,z%6);z/=6;assert(rankof[m]==2);bas.push_back(m);special.insert(m);}cases++;auto s=subspace(bas);U km,lm;if(!check(s,special,km,lm))continue;baseok++;dims[__builtin_ctz(s.size())]++;extend(s,special,km,lm);}printf("k=%d cases=%lld valid spans=%lld dims:",k,cases,baseok);for(auto [d,n]:dims)printf(" %d:%lld",d,n);printf(" nodes:");for(int d=0;d<=5;d++)printf(" %d:%lld",d,nodes[d]);printf(" extensions=%lld unique=%zu\n",found,codes.size());if(!codes.empty()){
    U line[5]{};for(int i=0;i<5;i++){int a=i==4?0:1,b=i==4?1:i;for(int t=1;t<=3;t++)line[i]|=1<<(mul(a,t)|(mul(b,t)<<2));}
    map<array<int,5>,vector<U>> gr;for(int m=0;m<65536;m++)if(rankof[m]==4){array<int,5> per{};bool ok=true;for(int i=0;i<5;i++){U img=0;for(int x=1;x<16;x++)if(line[i]>>x&1)img|=1<<act(m,x);per[i]=-1;for(int j=0;j<5;j++)if(line[j]==img)per[i]=j;if(per[i]<0||(i<k)!=(per[i]<k))ok=false;}if(ok)gr[per].push_back(m);}
    vector<pair<U,U>> group;for(auto &[a,aa]:gr)for(auto &[b,bb]:gr){bool ok=true;for(int i=0;i<k;i++)if(a[i]!=b[i])ok=false;if(ok)for(U x:aa)for(U y:bb)group.push_back({y,inv(x)});}printf("group=%zu\n",group.size());int cnum=0;FILE *f=fopen((string("reps")+to_string(k)+".txt").c_str(),"w");assert(f);while(!codes.empty()){auto c=*codes.begin();int cnt=0,st=0;for(auto [l,r]:group){auto d=c;for(U &m:d)m=mm(mm(l,m),r);sort(d.begin(),d.end());cnt+=codes.erase(d);st+=(d==c);}assert(cnt*st==group.size());printf("orbit %d size=%d stab=%d\n",cnum,cnt,st);fprintf(f,"%d %d %d",cnum,cnt,st);for(U m:c)fprintf(f," %d",m);fprintf(f,"\n");cnum++;}fclose(f);printf("orbits=%d\n",cnum);}}}
