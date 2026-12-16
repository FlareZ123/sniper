#include <array>
#include <vector>
#include <set>
#include <map>
#include <unordered_map>
#include <algorithm>
#include <cstdio>
#include <cstdint>
#include <cassert>
#include <cstring>
#include <string>
#include <chrono>
#include <filesystem>
#include <sys/wait.h>
#include <unistd.h>
#include <fcntl.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
int pc(u32 x){return __builtin_popcount(x);}int ctz(u32 x){return __builtin_ctz(x);}int parity(u32 x){return __builtin_parity(x);}int msb(u32 x){return 31-__builtin_clz(x);}
int v[65536][16],tv[65536][16],rk[65536],km[65536],lm[65536];
int alpha_of[1<<16];u32 bmask[32][16];vector<int> rank1;
struct PM{array<int,16> p,a;};vector<PM> pms;vector<int> pgroup[16];
struct Case{int th,param;u32 A,D;};vector<Case> cases;int wp[16];
vector<int> basis(u32 points){vector<int>b;u32 s=1;while(points&~s){int x=ctz(points&~s);b.push_back(x);u32 old=s;while(old){int j=ctz(old);old&=old-1;s|=1u<<(x^j);}}assert(s==points);return b;}
u32 ann(u32 S,int n){u32 a=0;for(int x=0;x<(1<<n);x++){bool ok=true;u32 s=S;while(s){int j=ctz(s);s&=s-1;if(parity(j&x)){ok=false;break;}}if(ok)a|=1u<<x;}return a;}
int mv(const int *m,int a){int x=0;while(a){int j=ctz(a);a&=a-1;x^=m[j];}return x;}
u32 transmask(u32 m,const int* a){u32 out=0;while(m){int j=ctz(m);m&=m-1;out|=1u<<a[j];}return out;}
void init(const char* pairfile){for(int a=0;a<65536;a++){for(int p=1;p<16;p++){int j=ctz(p);v[a][p]=v[a][p^(1<<j)]^((a>>(4*j))&15);}int mask=0;for(int p=0;p<16;p++){mask|=1<<v[a][p];if(p&&!v[a][p])km[a]|=1<<p;}rk[a]=ctz(pc(mask));for(int l=1;l<16;l++)for(int j=0;j<4;j++)tv[a][l]|=parity(l&v[a][1<<j])<<j;for(int l=1;l<16;l++)if(!tv[a][l])lm[a]|=1<<l;}
 for(int l=0;l<32;l++)for(int p=0;p<16;p++)for(int j=0;j<4;j++)if(p>>j&1)bmask[l][p]|=u32(l)<<(5*j);
 for(int a=1;a<16;a++){u32 m=0;for(int p=0;p<16;p++)if(!parity(a&p))m|=1u<<p;alpha_of[m]=a;}
 rank1.push_back(0);for(int a=1;a<8;a++)for(int p=1;p<8;p++){int m=0;for(int j=0;j<3;j++)if(p>>j&1)m|=a<<(3*j);rank1.push_back(m);}
 for(int a=0;a<65536;a++)if(rk[a]==4){PM t;for(int p=0;p<16;p++)t.p[p]=v[a][p];for(int l=0;l<16;l++){for(int u=0;u<16;u++)if(tv[a][u]==l){t.a[l]=u;break;}}pgroup[t.a[10]].push_back(pms.size());pms.push_back(t);}
 assert(pms.size()==20160);for(int a=1;a<16;a++)assert(pgroup[a].size()==1344);
 FILE*f=fopen(pairfile,"r");assert(f);int n;assert(fscanf(f,"%d",&n)==1);for(int i=0;i<n;i++){Case c;assert(fscanf(f,"%d %d %u %u",&c.th,&c.param,&c.A,&c.D)==4);cases.push_back(c);}for(int w=1;w<16;w++)assert(fscanf(f,"%d",&wp[w])==1);fclose(f);assert(n==1806);
}
struct Row{u64 a[5]={};bool z()const{return !(a[0]|a[1]|a[2]|a[3]|a[4]);}void x(const Row&b){for(int i=0;i<5;i++)a[i]^=b.a[i];}int lead()const{for(int j=4;j>=0;j--)if(a[j])return 64*j+63-__builtin_clzll(a[j]);return -1;}};
Row multi(u32 m,int par){Row r;while(par){int j=ctz(par);par&=par-1;int k=20*j,q=k>>6,s=k&63;r.a[q]^=u64(m)<<s;if(s>44)r.a[q+1]^=u64(m)>>(64-s);}return r;}
struct Aff{Row r[280];bool set[280]={};unsigned char val[280]={};Row piv;bool bad=false;int n=0;
 bool insert(Row a,int b){int k;while((k=a.lead())>=0){if(!set[k]){set[k]=1;val[k]=b;r[k]=a;piv.a[k>>6]|=1ull<<(k&63);n++;return true;}a.x(r[k]);b^=val[k];}if(b)bad=true;return false;}
 void reduce(Row&a,int&b)const{for(;;){Row q;for(int i=0;i<5;i++)q.a[i]=a.a[i]&piv.a[i];int k=q.lead();if(k<0)return;a.x(r[k]);b^=val[k];}}
};
struct Prep{int n=0;u32 masks[6]={};u32 allowed=0;vector<pair<u32,int>> hull;bool ready=false;};
vector<pair<u32,int>> hull(u32 a,int n){vector<pair<u32,int>> out;if(!a)return out;int x=ctz(a);u32 diff=0;for(u32 t=a;t;t&=t-1)diff|=1u<<(ctz(t)^x);u32 h=ann(diff,n);for(int v:basis(h))out.push_back({u32(v),parity(v&x)});return out;}
struct KClass{
 int M[5],K[16][16]={},pl[32]={},kl[32]={},lp[16]={};u32 sing=0;
 unordered_map<u64,Prep> cache;
 KClass(const array<int,5>&b){copy(b.begin(),b.end(),M);for(int l=1;l<32;l++){int a=mv(M,l);assert(rk[a]>=2);if(rk[a]<4){sing|=1u<<l;pl[l]=km[a];kl[l]=lm[a];for(int p=1;p<16;p++)if(pl[l]>>p&1){assert(!lp[p]);lp[p]=l;}}}assert(pc(sing)==15||pc(sing)==13);for(int p=1;p<16;p++)assert(lp[p]);for(int k=0;k<16;k++)for(int p=0;p<16;p++){for(int i=0;i<5;i++)K[k][p]|=parity(k&v[M[i]][p])<<i;}cache.reserve(4096);}
 Prep&prep(u32 A,u32 D,int th){u64 key=(u64(A)<<17)|(u64(D)<<1)|(th-1);auto it=cache.find(key);if(it!=cache.end())return it->second;auto la=basis(A),pb=basis(D);int nr=la.size(),nc=pb.size(),nn=nr*nc;int R[9]={};
 for(int j=0;j<4;j++){int x=0;for(int u=0;u<nc;u++)for(int v=0;v<nr;v++)x|=parity(la[v]&K[1<<j][pb[u]])<<(nr*u+v);while(x){int i=msb(x);if(!R[i]){R[i]=x;break;}x^=R[i];}}
 int free[9],n=0;for(int i=0;i<nn;i++)if(!R[i])free[n++]=i;assert(n<=5&&n>0);if(th==2)assert(n==5&&nn==9);
 auto syn=[&](int x){for(int i=nn-1;i>=0;i--)if(R[i]&&(x>>i&1))x^=R[i];int s=0;for(int i=0;i<n;i++)s|=((x>>free[i])&1)<<i;return s;};
 Prep out;out.n=n;out.ready=true;for(int j=0;j<nn;j++){int z=syn(1<<j);for(int i=0;i<n;i++)if(z>>i&1)out.masks[i]^=bmask[la[j%nr]][pb[j/nr]];}
 if(th==2){u32 f=0;for(int x:rank1)f|=1u<<syn(x);out.allowed=~f;out.hull=hull(out.allowed,n);}else out.allowed=1;return cache.emplace(key,move(out)).first->second;
 }
 vector<array<int,32>> Hmaps(){vector<array<int,32>> H;int src[5]={18,31,6,3,9},iv[32]={};for(int l=0;l<32;l++)iv[mv(src,l)]=l;for(int v1=1;v1<8;v1++)for(int v2=1;v2<8;v2++)if(v2!=v1)for(int v3=1;v3<8;v3++)if(v3!=v1&&v3!=v2&&v3!=(v1^v2))for(int u1=8;u1<32;u1++)if(sing>>u1&1)for(int u2=8;u2<32;u2++)if((u1>>3)!=(u2>>3)&&(sing>>u2&1)&&(sing>>(u1^u2)&1)&&(sing>>(v1^u1)&1)&&(sing>>(v2^u2)&1)&&(sing>>(v1^u1^v2^u2)&1)){
 int b[5]={v1,v2,v3,u1,u2};array<int,32>g;for(int x=0;x<32;x++)g[x]=mv(b,iv[x]);H.push_back(g);
 }return H;}
};
struct LC{int param,th;Prep* p;};
bool add_hull(Aff &a,const LC &c,const vector<pair<u32,int>>&h){bool change=false;for(auto [m,v]:h){int x=mv((const int*)c.p->masks,m);change|=a.insert(multi(x,c.param),v);if(a.bad)break;}return change;}
bool propagate(Aff&a,const LC&c){int n=c.p->n;Row pr[6];int pv[6]={},comb[6]={},np=0;vector<pair<int,int>> rel;
 for(int j=0;j<n;j++){Row r=multi(c.p->masks[j],c.param);int v=0,co=1<<j;a.reduce(r,v);for(int i=0;i<np;i++){int p=pr[i].lead();if(r.a[p>>6]>>(p&63)&1){r.x(pr[i]);v^=pv[i];co^=comb[i];}}if(r.z())rel.push_back({co,v});else{pr[np]=r;pv[np]=v;comb[np]=co;np++;}}
 if(c.th==1){for(auto [m,v]:rel)if(v)return false;if(!np){a.bad=true;return false;}if(np>=2)return false;int x=1;for(;x<(1<<n);x++){bool ok=true;for(auto [m,v]:rel)if(parity(x&m)){ok=false;break;}if(ok)break;}assert(x<(1<<n));return a.insert(multi(c.p->masks[ctz(x)],c.param),1);}
 u32 ok=0;for(u32 z=c.p->allowed;z;z&=z-1){int x=ctz(z);bool yes=true;for(auto [m,v]:rel)if(parity(x&m)!=v){yes=false;break;}if(yes)ok|=1u<<x;}if(!ok){a.bad=true;return false;}return add_hull(a,c,hull(ok,n));
}
bool closure(Aff&a,const vector<LC>&cs){for(;;){bool ch=false;for(auto&c:cs){ch|=propagate(a,c);if(a.bad)return false;}if(!ch)return true;}}
struct RLess{bool operator()(const Row&a,const Row&b)const{for(int j=4;j>=0;j--)if(a.a[j]!=b.a[j])return a.a[j]<b.a[j];return false;}};
struct CNF{int n=0;vector<vector<int>> clauses;map<pair<int,int>,int> gates;int gate(int a,int b){if(a>b)swap(a,b);auto key=make_pair(a,b);auto it=gates.find(key);if(it!=gates.end())return it->second;int c=++n;clauses.push_back({-a,-b,-c});clauses.push_back({a,b,-c});clauses.push_back({a,-b,c});clauses.push_back({-a,b,c});gates[key]=c;return c;}};
string emit(const Aff&aff,const vector<LC>&cs,int id,int pi,int hi,const string& outdir){map<Row,int,RLess> freq;vector<vector<pair<Row,int>>> data;vector<u32> forbidden;
 for(auto&c:cs){vector<pair<Row,int>> dd;u32 mask=0;for(int j=0;j<c.p->n;j++){Row r=multi(c.p->masks[j],c.param);int v=0;aff.reduce(r,v);dd.push_back({r,v});}
 // Only emit forbidden syndromes compatible with the current affine system.
 int n=c.p->n;for(int z=0;z<(1<<n);z++){if(c.th==2?(c.p->allowed>>z&1):z!=0)continue;Aff b=aff;for(int j=0;j<n;j++)b.insert(multi(c.p->masks[j],c.param),z>>j&1);if(!b.bad)mask|=1u<<z;}
 if(!mask)continue;for(auto&[r,v]:dd)if(!r.z())freq[r]++;data.push_back(move(dd));forbidden.push_back(mask);
 }
 vector<pair<Row,int>> forms(freq.begin(),freq.end());sort(forms.begin(),forms.end(),[](auto&a,auto&b){return a.second>b.second;});Row rr[280],co[280];bool set[280]={};map<Row,Row,RLess> rep;int rank=0;
 for(auto&[a,f]:forms){Row r=a,c;for(;;){int k=r.lead();if(k<0)break;if(!set[k]){int i=rank++;c.a[i>>6]^=1ull<<(i&63);set[k]=1;rr[k]=r;co[k]=c;c=Row();c.a[i>>6]=1ull<<(i&63);break;}r.x(rr[k]);c.x(co[k]);}assert(!c.z());rep[a]=c;}
 CNF cn;cn.n=rank;map<Row,int,RLess> vars;for(auto&[r,c]:rep){vector<int> bits;for(int j=0;j<rank;j++)if(c.a[j>>6]>>(j&63)&1)bits.push_back(j+1);assert(!bits.empty());while(bits.size()>1){vector<int>b;for(int j=0;j<(int)bits.size();j+=2)b.push_back(j+1==(int)bits.size()?bits[j]:cn.gate(bits[j],bits[j+1]));bits=move(b);}vars[r]=bits[0];}
 for(int i=0;i<(int)data.size();i++)for(u32 t=forbidden[i];t;t&=t-1){int z=ctz(t);vector<int> cl;for(int j=0;j<(int)data[i].size();j++){auto&[r,v]=data[i][j];int b=(z>>j&1)^v;if(r.z()){assert(!b);continue;}int l=vars[r];cl.push_back(b?-l:l);}assert(!cl.empty());cn.clauses.push_back(cl);}
 string path=outdir+"/case_"+to_string(id)+"_"+to_string(hi)+"_"+to_string(pi)+".cnf";FILE*f=fopen(path.c_str(),"w");assert(f);fprintf(f,"p cnf %d %zu\n",cn.n,cn.clauses.size());for(auto&cl:cn.clauses){for(int l:cl)fprintf(f,"%d ",l);fprintf(f,"0\n");}fclose(f);printf("CNF %s active=%d vars=%d clauses=%zu\n",path.c_str(),rank,cn.n,cn.clauses.size());return path;
}
// Direct child invocation: no shell expansion of file names.
int execute(const vector<string>& args,const string& output){
 pid_t child=fork();assert(child>=0);if(child==0){int fd=open(output.c_str(),O_WRONLY|O_CREAT|O_TRUNC,0600);if(fd<0)_exit(126);dup2(fd,STDOUT_FILENO);dup2(fd,STDERR_FILENO);close(fd);vector<char*> a;for(auto&s:args)a.push_back(const_cast<char*>(s.c_str()));a.push_back(nullptr);execvp(a[0],a.data());_exit(127);}int status;assert(waitpid(child,&status,0)==child);return WIFEXITED(status)?WEXITSTATUS(status):128+WTERMSIG(status);
}
string outdir,solver,checker;
// 0 = independently checked UNSAT; 1 = SAT; 2 = unresolved/error.
int certify(const string& cnf){string proof=cnf+".lrat",output=cnf+".out",checklog=cnf+".check";
 int rc=execute({solver,"-q","--lrat","--no-binary","-t","15",cnf,proof},output);
 if(rc==20){int check=execute({checker,cnf,proof},checklog);if(check==0){printf("CERTIFIED %s\n",cnf.c_str());std::filesystem::remove(cnf);std::filesystem::remove(proof);std::filesystem::remove(output);std::filesystem::remove(checklog);return 0;}printf("CHECK_FAILED %s status=%d\n",cnf.c_str(),check);return 2;}
 printf("%s %s status=%d\n",rc==10?"SAT":"UNKNOWN",cnf.c_str(),rc);return rc==10?1:2;
}
struct Count{long long H=0,dim=0,empty=0,aff=0,shortbad=0,fullbad=0,surv=0,cert=0,sat=0,unknown=0;void add(const Count&c){H+=c.H;dim+=c.dim;empty+=c.empty;aff+=c.aff;shortbad+=c.shortbad;fullbad+=c.fullbad;surv+=c.surv;cert+=c.cert;sat+=c.sat;unknown+=c.unknown;}void print(){printf("H=%lld dim=%lld empty=%lld affine=%lld short=%lld full=%lld surv=%lld cert=%lld sat=%lld unknown=%lld",H,dim,empty,aff,shortbad,fullbad,surv,cert,sat,unknown);}};
using Target=pair<int,array<int,32>>;map<int,vector<Target>> targets;bool targeted=false;
Count run(const array<int,5>&b,int id){KClass K(b);auto H=K.Hmaps();Count n;n.H=H.size();assert(!H.empty());
 // fixed top annihilators: t0,t1,t0+t1, in fixed coordinates.
 u32 AA[3];int tc[3][3]={{0,23,30},{27,4,11},{27,19,21}};for(int i=0;i<3;i++){u32 m=1;for(int x:tc[i]){u32 q=m;while(q){int j=ctz(q);q&=q-1;m|=1u<<(j^x);}}AA[i]=ann(m,5);}
 int hi=-1;for(auto&g:H){hi++;if(targeted && none_of(targets[id].begin(),targets[id].end(),[&](const Target&t){return t.second==g;}))continue;u32 a1=transmask(AA[1],g.data()),E=ann(a1,5);int good=0;for(u32 t=a1&~1u;t;t&=t-1){int l=ctz(t);for(u32 z=K.kl[l];z;z&=z-1){int k=ctz(z);u32 D=0;for(int p=0;p<16;p++)if(E>>K.K[k][p]&1)D|=1u<<p;assert(pc(D)==8);good|=1<<alpha_of[D];}}assert(good);n.dim+=20160-1344*pc(good);
 // Collapse all local nonempty syndrome tests into allowable alpha images.
 u32 A[42];int alpha[42];Prep* all[42][16]={};int allow[16];fill(allow,allow+16,65534);for(int j=0;j<42;j++){auto&c=cases[j];A[j]=transmask(c.A,g.data());alpha[j]=alpha_of[c.D];assert(alpha[j]);int mask=0;for(int a=1;a<16;a++){u32 D=0;for(int p=0;p<16;p++)if(!parity(a&p))D|=1u<<p;auto &q=K.prep(A[j],D,2);all[j][a]=&q;if(q.allowed)mask|=1<<a;}allow[alpha[j]]&=mask;}
 vector<pair<int,int>> tests;for(int a=1;a<16;a++)if(allow[a]!=65534)tests.push_back({a,allow[a]});sort(tests.begin(),tests.end(),[](auto a,auto b){return pc(a.second)<pc(b.second);});
 vector<pair<Row,int>> heq;Prep rowp[1];vector<LC> rowcs;for(int i=0;i<3;i++)for(u32 t=transmask(AA[i],g.data())&~1u;t;t&=t-1){int l=ctz(t),par=i+1;if(pc(K.pl[l])==1)heq.push_back({multi(bmask[l][ctz(K.pl[l])],par),1});else{assert(pc(K.pl[l])==3&&rowcs.empty());auto &r=rowp[0];auto bs=basis(K.pl[l]|1);assert(bs.size()==2);r.n=2;for(int j=0;j<2;j++)r.masks[j]=bmask[l][bs[j]];rowcs.push_back({par,1,&r});}}
 for(int a=1;a<16;a++)if(good>>a&1)for(int pi:pgroup[a]){if(targeted && find(targets[id].begin(),targets[id].end(),Target(pi,g))==targets[id].end())continue;auto&pm=pms[pi];bool ok=true;for(auto [a,m]:tests)if(!(m>>pm.a[a]&1)){ok=false;break;}if(!ok){n.empty++;continue;}
 Aff aff;for(auto &[r,v]:heq)aff.insert(r,v);for(int w=1;w<16;w++){int p=pm.p[wp[w]];aff.insert(multi(bmask[K.lp[p]][p],w<<10),1);}if(aff.bad){n.aff++;continue;}
 vector<LC> cs;cs.reserve(1806);for(int j=0;j<42;j++){auto*p=all[j][pm.a[alpha[j]]];assert(p->allowed);cs.push_back({cases[j].param,2,p});add_hull(aff,cs.back(),p->hull);if(aff.bad)break;}if(aff.bad){n.aff++;continue;}
 for(auto&c:rowcs)cs.push_back(c);if(!closure(aff,cs)){n.shortbad++;continue;}
 for(int j=42;j<(int)cases.size();j++){auto&c=cases[j];u32 A=transmask(c.A,g.data()),D=transmask(c.D,pm.p.data());auto &p=K.prep(A,D,1);cs.push_back({c.param,1,&p});}
 if(!closure(aff,cs)){n.fullbad++;continue;}
 n.surv++;int cert=certify(emit(aff,cs,id,pi,hi,outdir));if(cert==0)n.cert++;else if(cert==1)n.sat++;else n.unknown++;printf("SURVIVOR id=%d P=%d H:",id,pi);for(int j=0;j<32;j++)printf(" %d",g[j]);puts("");fflush(stdout);
 }
 }
 if(targeted){assert(n.surv==(long long)targets[id].size());}else assert(n.dim+n.empty+n.aff+n.shortbad+n.fullbad+n.surv==n.H*20160);assert(n.cert+n.sat+n.unknown==n.surv);return n;
}
int main(int argc,char**argv){if(argc!=8&&argc!=9){fprintf(stderr,"usage: allk CATALOG PAIRDATA LO HI OUTDIR CADICAL CHECKER [TARGETS]\n");return 2;}init(argv[2]);int lo=atoi(argv[3]),hi=atoi(argv[4]);outdir=argv[5];solver=argv[6];checker=argv[7];std::filesystem::create_directories(outdir);if(argc==9){targeted=true;FILE*f=fopen(argv[8],"r");assert(f);int id,pi;while(fscanf(f,"%d %d",&id,&pi)==2){array<int,32> g;for(auto&x:g)assert(fscanf(f,"%d",&x)==1);auto t=Target(pi,g);auto&v=targets[id];assert(find(v.begin(),v.end(),t)==v.end());v.push_back(t);}fclose(f);}FILE*f=fopen(argv[1],"r");assert(f);array<int,5>b;int id=0;Count all;while(fscanf(f,"%d %d %d %d %d",&b[0],&b[1],&b[2],&b[3],&b[4])==5){if(id>=hi)break;if(id>=lo&&(!targeted||targets.count(id))){auto t=chrono::steady_clock::now();auto c=run(b,id);all.add(c);printf("id %d %.3fs ",id,chrono::duration<double>(chrono::steady_clock::now()-t).count());c.print();printf(" cumulative ");all.print();puts("");fflush(stdout);}id++;}fclose(f);assert(id==hi);printf("TOTAL %d..%d ",lo,hi);all.print();puts("");return all.sat||all.unknown?1:0;}
