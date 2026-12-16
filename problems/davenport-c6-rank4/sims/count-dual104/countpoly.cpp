#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct Vec {int x,y,z;};
Vec decode(int u){return {u%5,u/5%5,u/25};}
int encode(int x,int y,int z){return ((x%5+5)%5)+5*((y%5+5)%5)+25*((z%5+5)%5);}
int add(int a,int b){auto u=decode(a),v=decode(b);return encode(u.x+v.x,u.y+v.y,u.z+v.z);}
int sc(int a,int k){auto u=decode(a);return encode(k*u.x,k*u.y,k*u.z);}
int sh[4][12]={{1,1,5,5,25,25,31,31,26,26,30,30},{1,1,5,5,25,25,31,31,26,26,120,120},{1,1,5,20,25,25,34,121,29,101,30,30},{1,1,5,22,25,27,106,109,101,26,105,47}};
struct Block {U a=0,b=0,c=0;};
Block plus5(Block a, Block b){U s0=a.a^b.a,c0=a.a&b.a,s1=a.b^b.b^c0,c1=(a.b&b.b)|(c0&(a.b^b.b)),s2=a.c^b.c^c1,s3=(a.c&b.c)|(c1&(a.c^b.c));U f=s3|(s2&(s1|s0));U t0=s0^f,h0=s0&f,t1=s1^f^h0,h1=(s1&f)|(h0&(s1^f));return {t0,t1,s2^h1};}
struct Gauss{int n,nb,rank=0;vector<array<vector<Block>,5>> piv;Gauss(int n):n(n),nb((n+63)/64),piv(n){}
 int get(const vector<Block>&v,int i){const auto&b=v[i/64];int j=i%64;return ((b.a>>j)&1)+2*((b.b>>j)&1)+4*((b.c>>j)&1);}
 void set(vector<Block>&v,int i,int k){auto&b=v[i/64];U q=1ULL<<(i%64);if(k&1)b.a|=q;if(k&2)b.b|=q;if(k&4)b.c|=q;}
 bool insert(vector<Block> v){for(int i=0;i<nb;i++){U nz=v[i].a|v[i].b|v[i].c;while(nz){int j=i*64+__builtin_ctzll(nz);if(j>=n)break;if(j==n-1)return false;int x=get(v,j);if(piv[j][1].empty()){int inv=(x==1?1:x==2?3:x==3?2:4);piv[j][1].resize(nb);for(int t=j;t<n;t++)set(piv[j][1],t,get(v,t)*inv%5);for(int k=2;k<5;k++){piv[j][k].resize(nb);for(int t=i;t<nb;t++)piv[j][k][t]=plus5(piv[j][k-1][t],piv[j][1][t]);}rank++;return true;}for(int t=i;t<nb;t++)v[t]=plus5(v[t],piv[j][5-x][t]);nz=v[i].a|v[i].b|v[i].c;}}
 return true;}
};
vector<int> ker, chars, wt;vector<pair<int,int>> mon; // (character, exponent-code) code base 5
vector<int> chdeg;
vector<int> charRep(){vector<int> dual;for(int f=0;f<16;f++){int w=0;for(int j=0;j<12;j++)if(__builtin_parity(f&(j+4)))w|=1<<j;dual.push_back(w);}vector<int> reps;for(int m=0;m<4096;m++){int w=0;for(int j=0;j<12;j++)if(m>>j&1)w^=j+4;if(!w)ker.push_back(m);if(__builtin_popcount(m)>4)continue;int best=m;for(int d:dual){int q=m^d;if(make_pair(__builtin_popcount(q),q)<make_pair(__builtin_popcount(best),best))best=q;}if(best==m){chars.push_back(m);wt.push_back(__builtin_popcount(m));}}return reps;}
struct Basis {int mask;vector<int> e;};
struct Combo{int proj; vector<int> r; bool empty,full;};
int run(int s,const vector<int>& uniq,const vector<int>& k,int verbose){vector<int> u,n;for(size_t i=0;i<uniq.size();i++){int rem=k[i];while(rem){int a=min(4,rem);u.push_back(uniq[i]);n.push_back(a);rem-=a;}}int g=u.size();vector<Basis> basis;vector<int> ex(g);for(int j=0;j<(int)chars.size();j++){int h=wt[j];function<void(int,int,int)> walk=[&](int i,int rem,int parity){if(i==g){if(!parity)basis.push_back({chars[j],ex});return;}for(int d=0;d<=min(n[i],rem);d++){ex[i]=d;walk(i+1,rem-d,parity^(d&1));}};walk(0,4-h,h&1);}
 vector<vector<Combo>> cmb(125);vector<int> r(g);function<void(int,int)> comb=[&](int i,int sum){if(i==g){bool emp=1,full=1;for(int j=0;j<g;j++){emp&=r[j]==0;full&=r[j]==n[j];}cmb[sum].push_back({sum,r,emp,full});return;}for(int a=0;a<=n[i];a++){r[i]=a;comb(i+1,add(sum,sc(u[i],2*a)));}};comb(0,0);
 int nb=basis.size(), nr=0;Gauss G(nb+1);for(int mask:ker){if(mask>>11&1)continue;int proj=0;for(int j=0;j<12;j++)if(mask>>j&1)proj=add(proj,sh[s][j]);int neg=sc(proj,4);for(auto&c:cmb[neg]){vector<array<int,5>> pow(g);for(int j=0;j<g;j++){pow[j][0]=1;int z=(n[j]-2*c.r[j]+10)%5;for(int d=1;d<=4;d++)pow[j][d]=pow[j][d-1]*z%5;}vector<Block> row(G.nb);for(int j=0;j<nb;j++){auto&B=basis[j];int v=__builtin_parity(B.mask&mask)?4:1;for(int l=0;l<g&&v;l++)v=v*pow[l][B.e[l]]%5;G.set(row,j,v);}G.set(row,nb,(mask==0&&c.empty)?1:0);nr++;if(!G.insert(move(row))){if(verbose)cout<<"excluded "<<s<<" rows "<<nr<<" rank "<<G.rank<<" vars "<<nb<<" counts ";if(verbose){for(int v:k)cout<<v<<",";cout<<"\n";}return 1;}}}
 if(verbose){cout<<"survive "<<s<<" rows "<<nr<<" rank "<<G.rank<<" vars "<<nb<<" counts ";for(int v:k)cout<<v<<",";cout<<"\n";}return 0;}
int main(int argc,char**argv){charRep();int a=argc>1?atoi(argv[1]):0,b=argc>2?atoi(argv[2]):a+1;for(int s=a;s<b;s++){vector<int> uniq(sh[s],sh[s]+12);sort(uniq.begin(),uniq.end());uniq.erase(unique(uniq.begin(),uniq.end()),uniq.end());vector<int> count(uniq.size());for(int j=0;j<12;j++)count[find(uniq.begin(),uniq.end(),sh[s][j])-uniq.begin()]++;vector<int> k(uniq.size());int sing=0;for(int j=0;j<12;j++)sing=add(sing,sh[s][j]);set<vector<int>> profiles;function<void(int,int,int)> walk=[&](int i,int rem,int sum){if(i==(int)uniq.size()){if(!rem&&!sum)profiles.insert(k);return;}for(int j=0;j<=min(3*count[i],rem);j++){k[i]=j;walk(i+1,rem-j,add(sum,sc(uniq[i],2*j)));}};walk(0,13,sing);int ex=0,tot=0;cout<<"shape "<<s<<" profiles "<<profiles.size()<<"\n";for(auto&v:profiles){ex+=run(s,uniq,v,1);tot++;cout.flush();}cout<<"RESULT "<<s<<" excluded "<<ex<<" / "<<tot<<"\n";}}
