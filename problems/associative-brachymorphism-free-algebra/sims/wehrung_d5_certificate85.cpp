// Exhaustive mixed-factor degree-five collisions for F2<x,y>.
// Output constraints using unsigned integer polynomial bitsets.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <unordered_map>
#include <initializer_list>
using U=uint64_t;
int worddeg(int i){return 31-__builtin_clz(i+1);}
int deg(U p){return p?worddeg(63-__builtin_clzll(p)):-1;}
int wm(int i,int j){int d=worddeg(i),e=worddeg(j);return (1<<(d+e))-1+((i+1-(1<<d))<<e)+(j+1-(1<<e));}
U mul(U p,U q){U r=0;while(p){int i=__builtin_ctzll(p);p&=p-1;U qq=q;while(qq){int j=__builtin_ctzll(qq);qq&=qq-1;r^=U(1)<<wm(i,j);}}return r;}
struct Record {U pair;uint32_t p,q;};
// Solve v + k = l*q or q*l, k scalar. v has degree 5, l degree 1.
// Eliminate each top word with the chosen pivot x or y at the indicated end.
// When elimination finishes, the residue must be scalar. Returns q and k.
bool divide_linear(U v,U l,bool left,U &q,U &k){
  int pivot=(l&2)?0:1;q=0;
  for(int n=5;n>=1;--n){
    int start=(1<<n)-1;
    for(int w=0;w<(1<<n);++w){
      if((left?(w>>(n-1)):(w&1))!=pivot)continue;
      if(!(v&(U(1)<<(start+w))))continue;
      int rest=left?(w&((1<<(n-1))-1)):(w>>1);
      U t=U(1)<<((1<<(n-1))-1+rest);
      q^=t; v^=left?mul(l,t):mul(t,l);
    }
    if(v&(((U(1)<<(1<<n))-1)<<start))return false;
  }
  k=v;assert(k<=1);return true;
}
std::array<bool,16384> g{};
std::unordered_map<U,bool> g4;
constexpr unsigned ones[]={
3,14,15,22,23,37,41,43,49,51,58,60,62,194,195,198,199,202,203,206,207,243,245,248,255,346,347,350,351,608,609,676,677,678,679,684,685,686,687,771,774,775,779,782,783,819,820,821,825,830,831,946,947,962,963,974,975,1008,1009,1014,1015,1020,1021,1090,1091,1094,1095,1106,1107,1110,1111,1131,1133,1144,1151,2179,2187,2199,2206,2209,2211,2217,2219,2228,2230,2237,2239,3075,3087,3091,3102,3105,3107,3116,3118,3121,3123,3133,3135,3267,3279,3287,3290,3301,3304,3312,3324,3843,3855,3862,3867,3876,3881,3891,3903,4035,4047,4050,4063,4064,4077,4083,4095,4192,4193,4355,4358,4359,4371,4374,4375,4395,4396,4397,4409,4414,4415,5156,5157,5158,5159,5172,5173,5174,5175,5418,5419,5442,5443,5462,5463,5480,5481,5486,5487,5500,5501,6531,6542,6551,6555,6564,6571,6577,6591,7619,7626,7639,7647,7648,7659,7669,7679,8365,8367,8705,8707,8713,8715,8727,8732,8737,8739,8745,8747,8758,8767,9269,9271,9795,9805,9812,9816,9831,9835,9842,9855,10265,10267,10297,10299,10776,10778,10881,10883,10900,10902,10908,10910,10921,10923,10940,10942,11971,11973,11984,11991,12011,12015,12026,12031,12289,12291,12303,12305,12307,12316,12321,12323,12334,12337,12339,12351,12483,12492,12501,12504,12519,12522,12531,12543,13059,13068,13076,13081,13094,13099,13107,13116,13251,13263,13264,13277,13282,13295,13299,13311,14147,14152,14167,14173,14178,14187,14199,14207,14360,14362,15235,15236,15249,15255,15272,15278,15291,15295,15361,15363,15372,15374,15388,15390,15409,15411,15420,15422,15555,15557,15560,15567,15603,15607,15610,15615,16131,16132,16137,16143,16176,16182,16187,16191,16320,16333,16335,16341,16343,16360,16362,16368,16370,16383};
bool val(U p){assert(deg(p)<=3);return g[p>>1]^(p&1);}
void assign4(U p,bool v){assert(deg(p)==4);bool bit=v^(p&1);auto [it,fresh]=g4.emplace(p>>1,bit);assert(it->second==bit);}
void emit(const Record&a,U p,U q,U k){
  bool want=(val(a.p)&&val(a.q))^k^((a.p&a.q)&1);
  if(deg(p)<=3&&deg(q)<=3){assert((val(p)&&val(q))==want);return;}
  U l=deg(p)==4?q:p,v=deg(p)==4?p:q;assert(deg(l)==1);
  if(!val(l)){assert(!want);return;}assign4(v,want);
}
int main(){
  for(auto i:ones)g[i]=true;
  assert(!val(0)&&!val(2)&&!val(4)&&val(6));
  U count=0;
  for(int d=2;d<=4;++d)for(int a=1;a<d;++a){int b=d-a;
    for(U p=U(1)<<((1<<a)-1);p<(U(1)<<((1<<(a+1))-1));++p)
      for(U q=U(1)<<((1<<b)-1);q<(U(1)<<((1<<(b+1))-1));++q){
        U v=mul(p,q);assert(deg(v)==d);bool bit=val(p)&&val(q);
        if(d<4){assert(val(v)==bit);if(d==3)assert((v>>1)!=139);}else assign4(v,bit);++count;
      }
  }
  assert(count==407556&&g4.size()==392100&&!val(278));
  assert((mul(3,278)^mul(11,21))==1);
  fprintf(stderr,"verified %llu lower products and free degree-three scalar pair 139\n",(unsigned long long)count);
  std::vector<Record> recs;recs.reserve(7833600);
  for(U p=8;p<128;++p)for(U q=128;q<32768;++q){
    U a=mul(p,q),b=mul(q,p);assert(deg(a)==5&&deg(b)==5);
    recs.push_back({a&~U(1),uint32_t(p),uint32_t(q)});
    recs.push_back({b&~U(1),uint32_t(q),uint32_t(p)});
  }
  fprintf(stderr,"%zu mixed factorizations\n",recs.size());
  std::sort(recs.begin(),recs.end(),[](auto&a,auto&b){return a.pair<b.pair;});
  U mixed=0,lin=0,groups=0,checked=0;
  for(size_t i=0;i<recs.size();){size_t j=i+1;while(j<recs.size()&&recs[j].pair==recs[i].pair)++j;++groups;
    auto a=recs[i];
    for(size_t k=i+1;k<j;++k){auto b=recs[k];emit(a,b.p,b.q,(b.p&b.q)&1);++mixed;}
    U v=a.pair;
    for(int side=0;side<2;++side){bool left=side==0;
      // Top homogeneous coefficient vectors constrain the linear factor.
      // Avoid divisions unless rows/columns zero or identical.
      unsigned rows[2]={0,0};
      for(int w=0;w<32;++w)if(v&(U(1)<<(31+w))){int c=left?w>>4:w&1;int t=left?w&15:w>>1;rows[c]|=1u<<t;}
      U linpart=rows[0]==0?4:rows[1]==0?2:rows[0]==rows[1]?6:0;
      if(!linpart)continue;
      for(int c=0;c<2;++c){U l=linpart+c,q,k;++checked;
        if(divide_linear(v,l,left,q,k)){assert(deg(q)==4);assert((left?mul(l,q):mul(q,l))==(v^k));emit(a,left?l:q,left?q:l,k);++lin;}
      }
    }
    i=j;
  }
  assert(groups==7743120&&mixed==90480&&lin==2491488&&g4.size()==394782);
  fprintf(stderr,"groups %llu mixed collisions %llu linear collisions %llu division attempts %llu\n",(unsigned long long)groups,(unsigned long long)mixed,(unsigned long long)lin,(unsigned long long)checked);
}

