// Exact non-GF16-linear rank-four residual obstruction on prefixes with a scalar plane.
// Depends on the field/mask helpers in rank7_additive_rank3_glue22.cpp.
#define main additive3_main
#include "rank7_additive_rank3_glue22.cpp"
#undef main

struct Q4{Bits D;U64 meta;};
struct S4{Bits slopes;Mat R;};
struct Loc4{int idx=-1,d=0;};
struct C4{Key C;vector<Q4> queries;};
vector<Key> h4;
vector<C4> c4;
map<Key,int> c4id;
vector<Bits> prod4,slopes4;
constexpr size_t stride4=16*256;
int subfield_generator=0;
bool isGF16(Mat R){for(int j=0;j<8;j++)if(app(R,mul[subfield_generator][1<<j])!=mul[subfield_generator][app(R,1<<j)])return false;return true;}

void make4(){set<Key> seen;for(int a=2;a<256;a+=2)for(int b=a+2;b<256;b+=2)if((a^b)>b)for(int c=b+2;c<256;c+=2)if((a^c)>c&&(b^c)>c&&(a^b^c)>c){Key H=expand({1,a,b,c});if(seen.count(H))continue;h4.push_back({1,a,b,c});for(int d:H)if(d)seen.insert(scale(H,inv[d]));}assert(h4.size()==791);}
void prep4(){prod4.resize(h4.size()*stride4);slopes4.resize(h4.size()*stride4);for(size_t hi=0;hi<h4.size();hi++){auto&H=h4[hi];Bits* p=&prod4[hi*stride4],*s=&slopes4[hi*stride4];for(int t=1;t<256;t++){int v=0;for(int i=0;i<4;i++)v|=tr[H[i]][t]<<i;if(!v)continue;for(int x=1;x<256;x++){p[v*256+x].add(mul[x][t]);s[v*256+x].add(mul[x][inv[t]]);}}}}
bool in16(int x){int y=x;for(int i=0;i<4;i++)y=mul[y][y];return x==y;}
Bits scale4(const Bits&D,int c){Bits B;D.each([&](int x){B.add(mul[x][c]);});return B;}
bool avoids4(const Bits&A,const Bits&B){return !((A.w[0]&B.w[0])|(A.w[1]&B.w[1])|(A.w[2]&B.w[2])|(A.w[3]&B.w[3]));}

// Enumerate one scalar-equivalence representative of the distinguished scalar
// plane L=<1,l>. Then every T>L is a nonzero coset of L, including all
// possible choices of the rank-four residual direction modulo L.
// We omit T<=GF16, which is not the scope of the prefix theorem.
void queries4(){make_spaces();gen_cosets();for(auto&[C,_]:records){int id=c4.size();c4id.emplace(C,id);c4.push_back({C,{}});}assert(c4.size()==3501);
 for(int a:tops){vector<Key> sub(256),crep(256);vector<array<Bits,256>> block(256);vector<array<Loc4,256>> loc(256);Key E=expand({1,a});int emod[256];for(int x=0;x<256;x++){int y=x;for(int e:E)y=min(y,x^e);emod[x]=y;}
  for(int r=2;r<256;r++){sub[r]=subspace(a,r);bool used[256]{};for(int x=0;x<256;x++){if(used[x])continue;crep[r].push_back(x);Key C;Bits D;for(int t:sub[r]){C.push_back(x^t);D.add(x^t);used[x^t]=true;}sort(C.begin(),C.end());Loc4 l;if(x&&sub[r].size()==16){auto [key,d]=canon(C);l={c4id.at(key),d};}for(int t:C){block[r][t]=D;loc[r][t]=l;}}}
  U64 flags=0,all=0,queries=0;for(int li=1;li<44;li++){int l=reps[li].basis[1];auto L=reps[li].space;int v[]={0,1,l,1^l};bool used[256]{};for(int x:L)used[x]=true;for(int p=2;p<256;p+=2){if(used[p])continue;for(int x:L)used[p^x]=true;if(in16(l)&&in16(p))continue;flags++;int rr[6],kk[6],n=0,generic=-1;for(int s=1;s<4;s++)for(int t=0;t<4;t++)if(t<(t^s)){int r=mul[p^v[t]][inv[v[s]]];assert(r!=0&&r!=1);rr[n]=r;kk[n]=((t&2)?1:0)^((s&2)?r:0);if(generic<0&&sub[r].size()==16)generic=n;n++;}assert(n==6&&generic>=0);
   for(int f:crep[l])if(f)for(int h=0;h<256;h++)if(emod[h]==h){all++;int c[6];Bits D;for(int j=0;j<6;j++){c[j]=h^mul[kk[j]][f];D|=block[rr[j]][c[j]];}if(D.has(0))continue;Loc4 L4=loc[rr[generic]][c[generic]];assert(L4.idx>=0&&L4.d);Bits B=scale4(D,inv[L4.d]);assert(!B.has(0));U64 meta=U64(a)|(U64(l)<<8)|(U64(p)<<16)|(U64(f)<<24)|(U64(h)<<32)|(U64(L4.d)<<40);c4[L4.idx].queries.push_back({B,meta});queries++;}
  }}fprintf(stderr,"PLANE4 a=%d flags=%llu scalar=%llu queries=%llu\n",a,(unsigned long long)flags,(unsigned long long)all,(unsigned long long)queries);fflush(stderr);
 }
}

// Enumerate every rank-four binary map modulo scalar conjugation,
// normalized by the trace row-space H. All 15 quotient constraints are
// imposed by successive mask intersections on a greedily chosen basis.
U64 generate4(const Key&C,vector<S4>&out){U64 count=0;for(size_t hi=0;hi<h4.size();hi++){const auto&H=h4[hi];const Bits*p=&prod4[hi*stride4],*s=&slopes4[hi*stride4];Bits M[16];bool fail=false;for(int v=1;v<16;v++){Bits bad;for(int x:C)bad|=p[v*256+x];M[v]=~bad;if(M[v].size()<=1){fail=true;break;}}if(fail)continue;
 int idx[16]{},n=1;bool used[16]{};used[0]=true;for(int j=0;j<4;j++){int b=0;for(int i=1;i<16;i++)if(!used[i]&&(!b||M[i].size()<M[b].size()))b=i;assert(b);for(int i=0;i<n;i++){idx[n+i]=idx[i]^b;used[idx[n+i]]=true;}n*=2;}
 M[idx[1]].each([&](int a){if(!a)return;(M[idx[2]]&shift(M[idx[3]],a)).each([&](int b){if(!b||a==b)return;int v[16]={0,a,b,a^b};Bits mc=M[idx[4]];for(int i=1;i<4;i++)mc=mc&shift(M[idx[4+i]],v[i]);mc.each([&](int c){if(!c||c==a||c==b||c==(a^b))return;for(int i=0;i<4;i++)v[i+4]=v[i]^c;Bits md=M[idx[8]];for(int i=1;i<8;i++)md=md&shift(M[idx[8+i]],v[i]);md.each([&](int d){for(int i=0;i<8;i++)if(d==v[i])return;for(int i=0;i<8;i++)v[i+8]=v[i]^d;int val[16];for(int i=0;i<16;i++)val[idx[i]]=v[i];Bits D;D.add(0);for(int i=1;i<16;i++)D|=s[i*256+val[i]];for(int x:C)assert(!D.has(x));Mat R=0;for(int j=0;j<8;j++){int t=1<<j,k=0;for(int i=0;i<4;i++)k|=tr[H[i]][t]<<i;R|=Mat(val[k])<<(8*j);}assert(matrank(R)==4);if(!isGF16(R)){out.push_back({D,R});count++;}});});});});
 }return count;}
struct R4Count{U64 maps=0,masks=0,queries=0,unique=0,checks=0,witnesses=0;};
void scan4(int i,R4Count&n,FILE*w){auto &q=c4[i].queries;if(q.empty())return;n.queries+=q.size();vector<S4> sl;U64 raw=generate4(c4[i].C,sl);assert(raw==sl.size());n.maps+=raw;sort(sl.begin(),sl.end(),[](auto&a,auto&b){return a.slopes.w<b.slopes.w;});sl.erase(unique(sl.begin(),sl.end(),[](auto&a,auto&b){return a.slopes.w==b.slopes.w;}),sl.end());n.masks+=sl.size();sort(q.begin(),q.end(),[](auto&a,auto&b){return a.D.w<b.D.w;});U64 unique=0,wits=0,checks=0;for(size_t j=0,k;j<q.size();j=k){for(k=j+1;k<q.size()&&q[k].D.w==q[j].D.w;k++);unique++;int b=0;for(int u=1;u<4;u++)if(__builtin_popcountll(q[j].D.w[u])>__builtin_popcountll(q[j].D.w[b]))b=u;for(auto&S:sl){checks++;if((S.slopes.w[b]&q[j].D.w[b])||!avoids4(S.slopes,q[j].D))continue;for(size_t t=j;t<k;t++){U64 x=q[t].meta;int a=x&255,l=(x>>8)&255,p=(x>>16)&255,f=(x>>24)&255,h=(x>>32)&255,d=(x>>40)&255;Mat R=outscale(S.R,d);assert(matrank(R)==4);fprintf(w,"WIT4 %d %d %d %d %d %llu\n",a,l,p,f,h,(unsigned long long)R);wits++;}break;}}
 n.unique+=unique;n.checks+=checks;n.witnesses+=wits;{lock_guard<mutex> lock(logmutex);printf("COS4 %d maps %llu masks %zu queries %zu unique %llu checks %llu witnesses %llu\n",i,(unsigned long long)raw,sl.size(),q.size(),(unsigned long long)unique,(unsigned long long)checks,(unsigned long long)wits);fflush(stdout);fflush(w);}}
int main(int argc,char**argv){if(argc!=5)return 2;int lo=atoi(argv[1]),hi=atoi(argv[2]),workers=atoi(argv[3]);assert(lo>=0&&lo<hi&&hi<=3501&&workers>=1&&workers<=4);init();for(int x=2;x<256;x++)if(in16(x)&&mul[mul[x][x]][mul[x][x]]!=x){subfield_generator=x;break;}assert(subfield_generator);fprintf(stderr,"GF16 generator %d; only non-GF16-linear rank-four maps retained\n",subfield_generator);make4();queries4();prep4();atomic<int> next{lo};vector<thread> threads;vector<R4Count> nc(workers);for(int k=0;k<workers;k++)threads.emplace_back([&,k](){string path=string(argv[4])+"-"+to_string(k)+".wit";FILE*w=fopen(path.c_str(),"w");assert(w);for(;;){int i=next.fetch_add(1);if(i>=hi)break;scan4(i,nc[k],w);}fclose(w);});for(auto&t:threads)t.join();R4Count n;for(auto&v:nc){n.maps+=v.maps;n.masks+=v.masks;n.queries+=v.queries;n.unique+=v.unique;n.checks+=v.checks;n.witnesses+=v.witnesses;}printf("DONE4 %d %d maps %llu masks %llu queries %llu unique %llu checks %llu witnesses %llu\n",lo,hi,(unsigned long long)n.maps,(unsigned long long)n.masks,(unsigned long long)n.queries,(unsigned long long)n.unique,(unsigned long long)n.checks,(unsigned long long)n.witnesses);}
