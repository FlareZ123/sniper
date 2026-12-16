// Scalar-plane prefixes: rank <=3 neighborhoods of GF16-linear maps.
// First enumerate only forbidden masks compatible with a quadratic base map.
#define main additive3_main
#include "rank7_additive_rank3_glue22.cpp"
#undef main
#include <unordered_set>
struct BHash{size_t operator()(const Bits&b)const {size_t h=0;for(U64 x:b.w)h^=hash<U64>{}(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct BEq{bool operator()(const Bits&a,const Bits&b)const{return a.w==b.w;}};
Bits bscale(const Bits&D,int c){Bits B;D.each([&](int x){B.add(mul[x][c]);});return B;}
Bits bsquare(const Bits&D){Bits B;D.each([&](int x){B.add(mul[x][x]);});return B;}
int powg(int a,int e){int r=1;while(e){if(e&1)r=mul[r][a];a=mul[a][a];e>>=1;}return r;}
vector<int> H,beta;
bool in16(int a){return powg(a,16)==a;}
void prepH(){set<int>s;for(int x=1;x<256;x++)s.insert(powg(x,15));H.assign(s.begin(),s.end());assert(H.size()==17);bool used[256]{};for(int b=1;b<256;b++)if(!used[b]){beta.push_back(b);for(int h:H)used[mul[b][h]]=true;}assert(beta.size()==15);}
using Set=unordered_set<Bits,BHash,BEq>;
struct Meta{int a,l,p,f,alpha,b;};
unordered_map<Bits,Meta,BHash,BEq> allmasks;
Bits canonical(Bits D){Bits best=D;for(int i=0;i<8;i++){for(int h:H){Bits B=bscale(D,h);if(B.w<best.w)best=B;}D=bsquare(D);}return best;}
void enumerate(){make_spaces();prepH();for(int a:tops){vector<Key> sub(256),crep(256);array<Bits,256> block;vector<array<Bits,15>> forb(256);Key E=expand({1,a});int emod[256];for(int x=0;x<256;x++){int y=x;for(int e:E)y=min(y,x^e);emod[x]=y;}
 for(int r=2;r<256;r++){sub[r]=subspace(a,r);bool used[256]{};for(int x:sub[r])block[r].add(x);for(int x=0;x<256;x++)if(!used[x]){crep[r].push_back(x);for(int y:sub[r])used[x^y]=true;}
  for(int j=0;j<15;j++){for(int y:sub[r])for(int h:H)forb[r][j].add(y^mul[beta[j]][h]);}}
 U64 flags=0,base=0,cand=0;size_t old=allmasks.size();for(int li=1;li<44;li++){int l=reps[li].basis[1];auto L=reps[li].space;int v[]={0,1,l,1^l};bool used[256]{};for(int x:L)used[x]=true;for(int p=2;p<256;p+=2){if(used[p])continue;for(int x:L)used[p^x]=true;if(in16(l)&&in16(p))continue;flags++;int rr[6],kk[6],n=0;for(int s=1;s<4;s++)for(int t=0;t<4;t++)if(t<(t^s)){rr[n]=mul[p^v[t]][inv[v[s]]];assert(rr[n]>1);kk[n]=((t&2)?1:0)^((s&2)?rr[n]:0);n++;}assert(n==6);
  for(int f:crep[l])if(f){base++;int kf[6];Bits D;for(int j=0;j<6;j++){kf[j]=mul[kk[j]][f];D|=shift(block[rr[j]],kf[j]);}
   for(int b=0;b<15;b++){Bits bad;for(int j=0;j<6;j++)bad|=shift(forb[rr[j]][b],kf[j]);(~bad).each([&](int x){if(emod[x]!=x)return;cand++;Bits Q=bscale(shift(D,x),inv[beta[b]]);for(int h:H)assert(!Q.has(h));allmasks.try_emplace(Q,Meta{a,l,p,f,x,beta[b]});});}
  }
 }}fprintf(stderr,"QBASE %d flags %llu base %llu candidates %llu new %zu total %zu\n",a,(unsigned long long)flags,(unsigned long long)base,(unsigned long long)cand,allmasks.size()-old,allmasks.size());fflush(stderr);}}
int main(int argc,char**argv){init();enumerate();Set canon;map<int,size_t> sizehist;for(auto&[D,m]:allmasks){Bits C=canonical(D);if(canon.insert(C).second)sizehist[C.size()]++;}printf("QMASK literal %zu canonical %zu\n",allmasks.size(),canon.size());for(auto&[s,n]:sizehist)printf("SIZE %d %zu\n",s,n);if(argc>1){FILE*f=fopen(argv[1],"wb");assert(f);for(auto&D:canon)fwrite(D.w.data(),sizeof(U64),4,f);fclose(f);}return 0;}
