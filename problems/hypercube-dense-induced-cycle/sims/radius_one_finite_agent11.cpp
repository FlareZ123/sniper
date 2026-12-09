#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
struct Cand{U mask;int i,j;};vector<Cand>pool[24];int base[768],A[]={0,102},B[]={85,51,120,45,30,75};U target=~U(0);int m,N;vector<int>des,cur,bad,idx;vector<U>val,miss,extra;mt19937 rng;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int lsb(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
U tagclose(int x){U a=U(1)<<x;for(int i=0;i<7;i++)a|=U(1)<<(x^(1<<i));return a;}
int desc(int x){int q=__builtin_parity(x),a=__builtin_parity(x>>1),p=x?__builtin_ctz(x):-1,b=2,h=0;if(p>=0&&p<m-1){b=(3*(p%2)+__builtin_popcount(x>>(p+2)))%6;h=p%16;for(unsigned y=x>>(p+2);y;y&=y-1)h^=(p+2+__builtin_ctz(y))%32;}return 32*(12*q+6*a+b)+h;}
U uncovered(int x){U z=extra[x]|val[x];for(int i=0;i<m;i++)z|=val[x^(1<<i)];return target&~z;}
long long total;void recalc(int x){U z=uncovered(x);total+=pc(z)-pc(miss[x]);if(z&&!miss[x]){idx[x]=bad.size();bad.push_back(x);}if(!z&&miss[x]){int k=idx[x];assert(k>=0);bad[k]=bad.back();idx[bad.back()]=k;bad.pop_back();idx[x]=-1;}miss[x]=z;}
void change(int x,int c){cur[x]=c;val[x]=pool[des[x]/32][c].mask;recalc(x);for(int i=0;i<m;i++)recalc(x^(1<<i));}
// Penalty for repeatedly unsatisfied constraints; sparse storage keeps memory bounded.
unordered_map<uint64_t,int> penalty;
int weight(int x,int t){auto it=penalty.find((uint64_t(x)<<7)|t);return it==penalty.end()?1:it->second;}
int opt(int y,bool randomtie){int w[128]={0};for(int j=-1;j<m;j++){int x=j<0?y:y^(1<<j);U rest=extra[x];if(x!=y)rest|=val[x];for(int i=0;i<m;i++){int z=x^(1<<i);if(z!=y)rest|=val[z];}for(U z=target&~rest;z;z&=z-1){int t=lsb(z);w[t]+=weight(x,t);}}
int lut[16][256];for(int i=0;i<16;i++){lut[i][0]=0;for(int b=1;b<256;b++)lut[i][b]=lut[i][b&(b-1)]+w[8*i+__builtin_ctz(b)];}auto score=[&](U x){int s=0;for(int i=0;i<16;i++){s+=lut[i][(uint8_t)x];x>>=8;}return s;};int old=score(val[y]),best=old,c=cur[y],ties=1;auto&P=pool[des[y]/32];for(int i=0;i<(int)P.size();i++){int s=score(P[i].mask);if(s>best){best=s;c=i;ties=1;}else if(s==best&&randomtie&&rng()%++ties==0)c=i;}if(c!=cur[y])change(y,c);return best-old;}
void save(string fn){ofstream o(fn);o<<total<<'\n';int n=0;for(int x=0;x<N;x++)if(cur[x]!=base[des[x]])n++;o<<n<<'\n';for(int x=0;x<N;x++)if(cur[x]!=base[des[x]]){auto c=pool[des[x]/32][cur[x]];o<<x<<' '<<c.i<<' '<<c.j<<'\n';}}
int main(int argc,char**argv){assert(argc==7);m=atoi(argv[1]);int steps=atoi(argv[2]),seed=atoi(argv[3]);rng.seed(seed);N=1<<m;ifstream f(argv[4]);for(int g=0;g<24;g++){int n;f>>n;pool[g].resize(n);for(auto &c:pool[g]){uint64_t lo,hi;f>>lo>>hi>>c.i>>c.j;c.mask=(U(hi)<<64)|lo;}for(int h=0;h<32;h++)f>>base[g*32+h];}if(argc>5){ifstream p(argv[5]);int n;p>>n;for(int v=0;v<768;v++){int i,j;p>>i>>j;auto&P=pool[v/32];auto it=find_if(P.begin(),P.end(),[&](auto &a){return a.i==i&&a.j==j;});assert(it!=P.end());base[v]=it-P.begin();}}
for(int x:A)target&=~(U(1)<<x);for(int x:B)target&=~(U(1)<<x);des.resize(N);cur.resize(N);val.resize(N);miss.resize(N);extra.resize(N);idx.assign(N,-1);for(int x=0;x<N;x++){int v=des[x]=desc(x);cur[x]=base[v];val[x]=pool[v/32][cur[x]].mask;int q=v/384,a=v/192%2,b=v/32%6;extra[x]=q?(tagclose(A[a])|tagclose(B[b])):0;}

for(int x=0;x<N;x++)recalc(x);
long long initial=total; int it=0;
for(;it<steps&&total;it++){
    int x=bad[rng()%bad.size()],j=int(rng()%(m+1))-1,y=j<0?x:x^(1<<j);
    int gain=opt(y,true);
    if(gain==0)for(U z=miss[x];z;z&=z-1){uint64_t k=(uint64_t(x)<<7)|lsb(z);auto&p=penalty[k];p=max(1,p)+1;}
}
assert(total==0); // search is not a proof: independently check the final assignment below
for(int x=0;x<N;x++){
    int d=desc(x); assert(d==des[x]); int q=d/384,a=d/192%2,b=d/32%6;
    int p=x?__builtin_ctz(x):-1;int matchB=(p<0||p>=m-1)?m-1:p+1;
    U z=pool[d/32][cur[x]].mask;
    if(q)z|=tagclose(A[a])|tagclose(B[b]);
    for(int i=0;i<m;i++){
        int y=x^(1<<i),e=des[y];
        assert(e/384==1-q);
        assert((e/192%2==a)==(i==0));
        assert((e/32%6==b)==(i==matchB));
        z|=pool[e/32][cur[y]].mask;
    }
    assert(z==~U(0)); // all 128 tags, including all ports, exactly checked
}
assert(argc==7);save(argv[6]);
cout<<"PASS m="<<m<<" vertices="<<N<<" initial="<<initial<<" steps="<<it<<"\n";
}
