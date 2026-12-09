// q=4,m=10: one nonfixed relative-Frobenius pair, and two other nonfixed classes
// from different conjugation orbits. Depends on conjugate_fixed10.cpp for exact field and quotient routines.
#define main fixed_census_main
#include "conjugate_fixed10.cpp"
#undef main
struct alignas(64) Block{uint64_t w[8]={};};
bool nonzero(const Block& b){uint64_t s=0;for(auto x:b.w)s|=x;return s;}
uint64_t pop(const Block& b){uint64_t s=0;for(auto x:b.w)s+=__builtin_popcountll(x);return s;}
void clearbit(Block& b,int i){b.w[i/64]&=~(1ULL<<(i%64));}
void setbit(Block& b,int i){b.w[i/64]|=1ULL<<(i%64);}
// All indices are zero-based. In the dense representation each row is the smaller orbit
// minimum, each block covers 512 consecutive oriented members of the larger orbit.
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):mins.size();assert(lo>=0&&lo<=hi&&hi<=(int)mins.size());uint64_t initial=0,after1=0,after2=0,afterpair=0,final=0,cutcount=0;auto start=chrono::steady_clock::now();
 for(int ix=lo;ix<hi;ix++){int b=mins[ix],c=sig[b];assert(b!=c);vector<int> ids;for(int z:pairmins)if(z!=b&&z!=c){ids.push_back(z);ids.push_back(sig[z]);}int n=ids.size(),nr=n/2,nb=(n+511)/512;assert(n==17202&&nr==8601);uint64_t total=uint64_t(nr)*(nr-1);initial+=total;
 vector<Block> live(size_t(nb)*nr);for(int j=0;j<nb;j++)for(int k=0;k<nr;k++){int begin=max(j*512,2*k+2),end=min(n,(j+1)*512);auto& z=live[size_t(j)*nr+k];for(int i=begin;i<end;){int t=i-j*512,w=t/64,finish=min(end,j*512+(w+1)*64),len=finish-i;uint64_t mask=len==64?~0ULL:((1ULL<<len)-1);z.w[w]|=mask<<(t%64);i=finish;}}
 vector<pair<int,int>> sparse;bool dense=true;int no=0;
 for(int x:slopes[b])for(int y:slopes[c]){if(!total)break;Cut cut(ex[x],ex[y]);cutcount++;vector<vector<uint16_t>> labs(n);vector<char> good(n);for(int i=0;i<n;i++)good[i]=cut.labels(ids[i],labs[i]);
 uint64_t nt=0;
 if(dense){vector<Block> post(5462);for(int j=0;j<nb;j++){fill(post.begin(),post.end(),Block{});Block valid;for(int i=j*512;i<min(n,(j+1)*512);i++)if(good[i]){int k=i-j*512;setbit(valid,k);for(int lab:labs[i])setbit(post[lab],k);}
 for(int k=0;k<nr;k++){auto& z=live[size_t(j)*nr+k];if(!nonzero(z))continue;if(!good[2*k]){z=Block{};continue;}
 #ifdef __AVX512F__
 __m512i v=_mm512_and_si512(_mm512_load_si512(&z),_mm512_load_si512(&valid));if(_mm512_test_epi64_mask(v,v)){const auto& a=labs[2*k];size_t t=0;for(;t+4<=a.size();t+=4){auto p0=_mm512_load_si512(&post[a[t]]),p1=_mm512_load_si512(&post[a[t+1]]),p2=_mm512_load_si512(&post[a[t+2]]),p3=_mm512_load_si512(&post[a[t+3]]);auto p=_mm512_or_si512(_mm512_or_si512(p0,p1),_mm512_or_si512(p2,p3));v=_mm512_andnot_si512(p,v);if(!_mm512_test_epi64_mask(v,v))break;}if(_mm512_test_epi64_mask(v,v))for(;t<a.size();t++)v=_mm512_andnot_si512(_mm512_load_si512(&post[a[t]]),v);}_mm512_store_si512(&z,v);
 #else
 for(int t=0;t<8;t++)z.w[t]&=valid.w[t];for(int lab:labs[2*k]){if(!nonzero(z))break;for(int t=0;t<8;t++)z.w[t]&=~post[lab].w[t];}
 #endif
 nt+=pop(z);
 }}
 if(nt<=2000000){sparse.reserve(nt);for(int k=0;k<nr;k++)for(int j=0;j<nb;j++){auto& z=live[size_t(j)*nr+k];for(int t=0;t<8;t++)while(z.w[t]){int r=__builtin_ctzll(z.w[t]);z.w[t]&=z.w[t]-1;int i=j*512+t*64+r;assert(i<n&&i>=2*k+2);sparse.emplace_back(k,i);}}assert(sparse.size()==nt);vector<Block>().swap(live);dense=false;}
 }else{array<int,5462> stamp{};int prev=-1,tag=0;size_t pos=0;for(auto [k,i]:sparse){if(!good[2*k]||!good[i])continue;if(k!=prev){++tag;prev=k;for(int lab:labs[2*k])stamp[lab]=tag;}bool ok=true;for(int lab:labs[i])if(stamp[lab]==tag){ok=false;break;}if(ok)sparse[pos++]={k,i};}sparse.resize(pos);nt=pos;}
 total=nt;if(no==0)after1+=nt;if(no==1)after2+=nt;no++;
 }
 afterpair+=total;assert(!dense||!total);for(auto [k,i]:sparse)if(survives({b,c,ids[2*k],ids[i]})){cout<<"UNRESOLVED "<<b<<' '<<c<<' '<<ids[2*k]<<' '<<ids[i]<<" ratios "<<rep[b]<<' '<<rep[c]<<' '<<rep[ids[2*k]]<<' '<<rep[ids[i]]<<endl;final++;}
 if((ix-lo)%10==0)cerr<<"progress "<<ix<<" initial "<<initial<<" after1 "<<after1<<" after2 "<<after2<<" afterpair "<<afterpair<<" final "<<final<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
 cout<<"DONE "<<lo<<' '<<hi<<" initial "<<initial<<" after1 "<<after1<<" after2 "<<after2<<" afterpair "<<afterpair<<" final "<<final<<" cuts "<<cutcount<<endl;return final?2:0;
}
