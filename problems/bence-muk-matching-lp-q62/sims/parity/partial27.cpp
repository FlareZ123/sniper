// A27: exact asymmetric conditional cuts from density blocks of parity fibres.
// Dependencies: A36's exact parity coordinates and integer row writer.
#define main parity36_main
#include "parity_couple36.cpp"
#undef main
#include "density27.hpp"
using Caps=array<int,12>;
const int Q27=64;
struct Choice27 {int a=-1,b=-1,ca=0,cb=0; I cost=INT64_MAX;};
Caps fullCaps(int a){Caps c;c.fill(1);for(int t=0;t<M;t++)if(info[a].run[t]!=255)c[info[a].run[t]]=info[a].len[t];return c;}
int card(const Caps& c){return accumulate(c.begin(),c.end(),1,multiplies<int>());}
int charge(int a,const Caps&c){int w=card(c);assert(w>0&&w<=weight[a]);return (Q27*weight[a]+w-1)/w;}
bool forceDrop(Caps& c,int i,int h){if(i==255)return false;c[i]=min(c[i],h);return c[i]>0;}
void pairPartial(U e,int a,bool repeatedStar,const vector<I>&x,Choice27&best){
 const auto&A=info[a];Caps c=fullCaps(a);int pe=0,w=repeatedStar?2:1,oi=a+(repeatedStar?NS:0);
 for(int t=0;t<M;t++){pe+=e>>t&1;int ex=w*A.pref[t]+(repeatedStar?pe:2*pe)-(t+1)-(repeatedStar?0:1);if(ex<=0)continue;if(ex>w||!forceDrop(c,A.run[t],A.before[t]))return;}
 pe=0;for(int t=0;t<M;t++){pe+=e>>t&1;int ex=w*A.pref[t]+(repeatedStar?pe:2*pe)-(t+1)-(repeatedStar?0:1);if(A.run[t]!=255&&c[A.run[t]]<=A.before[t])ex-=w;assert(ex<=0);}
 int ca=charge(a,c);I price=I(ca)*x[oi];if(price<best.cost)best={oi,-1,ca,0,price};
}
void pairCandidates(U e,const vector<I>&x,Choice27&best){
 U c=ALL^e,a=0;c&=c-1;while(c){U u=c&-c;c-=u;a|=u;if(c)c&=c-1;}assert(__builtin_popcount(a)==K&&pv(a,e,1,1));pairPartial(e,floorid[rankm(a)],true,x,best);
 int q[32],z=0;q[0]=1;for(int t=1;t<=M;t++){z+=e>>(t-1)&1;q[t]=t+1-2*z;}for(int t=M-1;t>=0;t--)q[t]=min(q[t],q[t+1]);if(q[0]<0)return;
 a=0;int last=0;for(int t=1;t<=M;t++){int v=min(K,min(t,q[t]));if(v>last)a|=1u<<(t-1);last=v;}assert(last==K&&pv(a,e,1,0));pairPartial(e,floorid[rankm(a)],false,x,best);
}
void setSingle(int a,const vector<I>&x,Choice27&best){if(a>=0&&I(Q27)*x[a]<best.cost)best={a,-1,Q27,0,I(Q27)*x[a]};}
void candidate(U e,int a,int b,const vector<I>&x,Choice27&best){
 I price=I(Q27)*(x[a]+x[NS+b]);if(price>=best.cost)return;
 if(coupled(e,a,b)){best={a,NS+b,Q27,Q27,price};return;}
 auto blocks=hd27::conditional(e,a,b);
 for(auto [ca,cb]:hd27::prices(blocks,weight[a],weight[b],Q27)){I z=I(ca)*x[a]+I(cb)*x[NS+b];if(z<best.cost)best={a,NS+b,ca,cb,z};}
}
Choice27 choose(U e,const vector<I>&x,int tries,int seed,Choice27 best){
 pairCandidates(e,x,best);if(!best.cost)return best;
 U c=ALL^e;c^=1u<<(31-__builtin_clz(c));assert(__builtin_popcount(c)==2*K);int n=splits.size();unsigned st=mix(e^mix(seed))%n,step=n>1?((mix(e+seed+123)%n)|1):1;while(gcd(step,unsigned(n))!=1)step+=2;
 for(int j=0;j<min(tries,n);j++){U a=_pdep_u32(splits[st],c),b=c^a;st=(st+step)%n;int fa=floorid[rankm(a)],ca=ceilid[rankm(a)],fb=floorid[rankm(b)],cb=ceilid[rankm(b)];candidate(e,fa,fb,x,best);candidate(e,fa,cb,x,best);candidate(e,ca,fb,x,best);candidate(e,ca,cb,x,best);if(!best.cost)break;}
 assert(best.a>=0);return best;
}
void partialRows(Writer&w,const vector<I>&x,int tries,int seed){
 vector<Choice27> choices(outs.size());
 #pragma omp parallel for schedule(dynamic,2048)
 for(size_t j=0;j<outs.size();j++){auto s=outs[j];if(x[yvar(s.t)]==0)continue;Choice27 o;setSingle(s.g,x,o);setSingle(s.f,x,o);setSingle(s.p1,x,o);setSingle(s.p2,x,o);choices[j]=choose(s.e,x,tries,seed,o);}
 vector<vector<P>> rows(NY);vector<I> costs(NY);I partial=0,pairs=0;
 for(size_t j=0;j<outs.size();j++){auto s=outs[j];auto o=choices[j];if(o.a<0)continue;rows[s.t].push_back({o.a,-o.ca});if(o.b>=0)rows[s.t].push_back({o.b,-o.cb});costs[s.t]+=o.cost;partial+=(o.ca>Q27||o.cb>Q27);pairs+=(o.b<0&&o.ca>Q27);}
 int nr=0;for(int t=0;t<NY;t++)if(I(Q27)*wy[t]*x[yvar(t)]>costs[t]){rows[t].push_back({yvar(t),Q27*wy[t]});w.row(move(rows[t]));nr++;}
 vector<Choice27> im(NI);
 #pragma omp parallel for schedule(dynamic,128)
 for(int i=0;i<NI;i++){if(!x[2*NS+NY+i])continue;Choice27 o;auto [a,b]=starPair(imgs[i]);setSingle(a,x,o);setSingle(b,x,o);im[i]=choose(imgs[i],x,tries,seed+876543,o);}
 int ni=0;for(int i=0;i<NI;i++){auto o=im[i];int v=2*NS+NY+i;if(o.a<0||I(Q27)*x[v]<=o.cost)continue;vector<P> row={{v,Q27},{o.a,-o.ca}};if(o.b>=0)row.push_back({o.b,-o.cb});w.row(move(row));ni++;}
 cerr<<"PARTIAL27 rows "<<nr<<" image rows "<<ni<<" restricted choices "<<partial<<" restricted pairs "<<pairs<<"\n";
}
int main(int argc,char**argv){if(argc!=7||atoi(argv[1])<3||atoi(argv[1])>9)return 2;prepare(atoi(argv[1]));vector<I>x(V);ifstream f(argv[3],ios::binary);f.read((char*)x.data(),8*V);assert(f&&f.peek()==EOF);for(auto a:x)assert(a>=0&&a<=1000000000);Writer w(argv[6]);partialRows(w,x,atoi(argv[4]),atoi(argv[5]));w.finish();}
