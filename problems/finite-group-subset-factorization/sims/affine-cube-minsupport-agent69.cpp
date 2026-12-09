#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
#include <map>
#include <sstream>
#include <fstream>
#include <tuple>
#include <cstdint>
using namespace std;using U=__uint128_t;
constexpr int Q=127;constexpr U ALL=(U(1)<<127)-1;
U bit(int i){return U(1)<<i;}int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
U rot(U x,int d){if(!d)return x;return ((x<<d)&ALL)|(x>>(127-d));}
U canon(U x){U best=x,z=x;while(z){int i=first(z);z^=bit(i);best=min(best,rot(x,(127-i)%127));}return best;}
vector<int> points(U x){vector<int> a;while(x){int i=first(x);x^=bit(i);a.push_back(i);}return a;}
int mul(int x,int y){int r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&128)x^=131;}return r;}
array<int,Q> powers;vector<int> reps;array<vector<U>,128> kernels;
void initfield(){powers[0]=1;for(int i=1;i<Q;i++)powers[i]=mul(powers[i-1],2);set<int> ps(powers.begin(),powers.end());if(ps.size()!=127||mul(powers.back(),2)!=1)abort();
 for(int g=1;g<Q;g++){int m=g,v=g;for(int i=1;i<7;i++){v=v*2%Q;m=min(m,v);}if(g==m)reps.push_back(g);}if(reps.size()!=18)abort();
 set<U> us={bit(0)};for(int d=0;d<4;d++){set<U> next;for(U u:us)for(int v=1;v<128;v++)if(!(u&bit(v))){U t=u,z=u;while(z){int i=first(z);z^=bit(i);t|=bit(i^v);}next.insert(t);}us.swap(next);}if(us.size()!=11811)abort();for(U u:us)for(int x:points(u))kernels[x].push_back(u);
 for(int x=1;x<128;x++)if(kernels[x].size()!=1395)abort();
}
struct Model{array<int,Q> a;array<array<uint8_t,Q>,Q> f;array<int,Q> t;int g;
 Model(array<int,3>d,vector<int> J,int gg):g(gg){for(int h=0;h<Q;h++)a[h]=powers[g*h%Q];int C=0;for(int j:J)C^=a[j];if(!C)abort();array<int,Q> b; b.fill(C);for(int j:J)b[j]^=a[j];
 for(int k:d){array<int,Q> c{};int h=0,s=0;for(int j=1;j<Q;j++){int prev=h;h=(h+k)%Q;c[h]=c[prev]^b[h];s^=c[h];}if((c[0]^c[(Q-k)%Q])!=b[0])abort();for(int &x:c)x^=s;b=c;}
 for(int r=0;r<Q;r++){t[r]=mul(a[r],C);for(int h=0;h<Q;h++)f[r][h]=mul(a[r],b[(h-r+Q)%Q]);}
 for(int r=0;r<2;r++)for(int h=0;h<Q;h++){int v=0;bool cover=false;for(int j:J){v^=f[r][(h-j+Q)%Q];cover|=(h-j+Q)%Q==r;}if(v!=(t[r]^(cover?a[h]:0)))abort();}
 }
 bool check(U R,const vector<int>&J,U &kernel){array<int,Q> v{};int tt=0;for(int r:points(R)){tt^=t[r];for(int h=0;h<Q;h++)v[h]^=f[r][h];}
 U D=0;for(int h=0;h<Q;h++){int vals[8],i=0;for(int j:J){int x=(h-j+Q)%Q;vals[i++]=v[x]^((R&bit(x))?a[h]:0);}for(int i=0;i<8;i++)for(int j=0;j<i;j++){int x=vals[i]^vals[j];if(!x||x==tt)return false;D|=bit(x);}if(pc(D)>112)return false;}
 for(U u:kernels[tt])if(!(u&D)){kernel=u;return true;}return false;
 }
};
struct Cube{int id;array<int,3>d;set<U> orbit;};
vector<Cube> readpack(string fn){ifstream in(fn);vector<Cube> c;string line;while(getline(in,line)){istringstream s(line);string tag;s>>tag;if(tag=="CUBE"){Cube x;s>>x.id>>x.d[0]>>x.d[1]>>x.d[2];c.push_back(x);}else if(tag=="PACK"){U S=0;for(int i=0,v;i<15;i++){s>>v;S|=bit(v);}c.back().orbit.insert(canon(S));}else if(tag=="END"){int id,cp;long long nodes,sols;s>>id>>nodes>>sols>>cp;if(cp)abort();}}
 return c;
}
vector<U> pack;vector<int> orbidx;vector<int> J;vector<Model> models;set<U> seen;long long nodes,cap,partitions,checks;bool capped,found;int maxdepth;
bool test(U R){U r=canon(R);if(!seen.insert(r).second)return false;++checks;for(auto &m:models){U u;if(m.check(r,J,u)){cout<<"WITNESS g="<<m.g<<" R";for(int x:points(r))cout<<" "<<x;cout<<" U";for(int x:points(u))cout<<" "<<x;cout<<"\n";return true;}}return false;}
bool dfs(U free,U holes,int k,const vector<int>&allowed){
 if(++nodes>cap&&cap){capped=true;return true;}maxdepth=max(maxdepth,8-k);if(!k){++partitions;if(pc(free|holes)!=7)abort();if(test(free|holes)){found=true;return true;}return false;}
 if((int)allowed.size()<k)return false;
 int cnt[Q]={};for(int a:allowed){U v=pack[a];while(v){int x=first(v);v^=bit(x);cnt[x]++;}}
 int m=1<<30,x=-1,zero=0;U rem=free;while(rem){int i=first(rem);rem^=bit(i);if(!cnt[i])zero++;if(cnt[i]<m){m=cnt[i];x=i;}}
 int h=7-pc(holes);if(zero>h)return false;if(x<0)abort();
 vector<int> next;next.reserve(allowed.size());for(int a:allowed)if(pack[a]&bit(x)){next.clear();for(int b:allowed)if(!(pack[a]&pack[b]))next.push_back(b);if(dfs(free&~pack[a],holes,k-1,next))return true;}
 if(h>0){next.clear();for(int b:allowed)if(!(pack[b]&bit(x)))next.push_back(b);if(dfs(free^bit(x),holes|bit(x),k,next))return true;}return false;
}
int main(int argc,char**argv){initfield();auto cs=readpack(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);cap=atoll(argv[4]);
 for(auto &c:cs)if(c.id>=lo&&c.id<hi&&!c.orbit.empty()&&(argc<6||(int)c.orbit.size()<=atoi(argv[5]))){
  J.clear();for(int k=0;k<8;k++){int s=0;for(int i=0;i<3;i++)if(k>>i&1)s+=c.d[i];J.push_back(s%Q);}models.clear();for(int g:reps)models.emplace_back(c.d,J,g);
  pack.clear();orbidx.clear();int oi=0;vector<U> orbs(c.orbit.begin(),c.orbit.end());for(U p:orbs){for(int j=0;j<Q;j++){pack.push_back(rot(p,j));orbidx.push_back(oi);}++oi;}
  nodes=partitions=checks=0;capped=found=false;seen.clear();maxdepth=0;
  cout<<"CUBE "<<c.id<<" "<<c.d[0]<<" "<<c.d[1]<<" "<<c.d[2]<<" orbits="<<orbs.size()<<"\n";cout.flush();
  for(int i=0;i<(int)orbs.size();i++){U s=orbs[i];vector<int> allowed;for(int a=i*Q;a<(int)pack.size();a++)if(!(pack[a]&s))allowed.push_back(a);if(dfs(ALL&~s,0,7,allowed))break;}
  cout<<"END "<<c.id<<" nodes="<<nodes<<" partitions="<<partitions<<" R="<<checks<<" capped="<<capped<<" found="<<found<<" depth="<<maxdepth<<"\n";cout.flush();if(found)return 0;
 }
}
