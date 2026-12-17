// Heterogeneous residual completion of a conditional matching coupling.
// A36 literal fibre data; A27 exact density breakpoints.
#define main parity36_main
#include "parity_couple36.cpp"
#undef main
#include "density27.hpp"
#include <random>
namespace wr27 {
vector<TI> outInfo;
void initOutside(){outInfo.resize(NY);for(int i=0;i<NY;i++){auto&v=outInfo[i];U a=ys[i];int p=0,j=0,w=1;for(int t=0;t<M;t++){p+=a>>t&1;v.pref[t]=p;v.run[t]=255;}for(int t=0;t<M;){if(!(a>>t&1)){t++;continue;}int l=t;while(t<M&&(a>>t&1))t++;int rr=t;if(rr==M)break;int len=rr-l+1;w*=len;for(int u=l;u<rr;u++){v.run[u]=j;v.before[u]=u-l+1;v.len[u]=len;}j++;}assert(w==wy[i]);}}
const int SCALE=1024;
vector<vector<U>> S;
vector<vector<int>> E;
vector<U> sm;
void init(){initOutside();S.resize(NS);E.resize(NY);for(U a=(1u<<K)-1;a<=ALL;a=nextm(a)){S[floorid[rankm(a)]].push_back(a);sm.push_back(a);}for(int i=0;i<(int)outs.size();i++)E[outs[i].t].push_back(i);for(int i=0;i<NS;i++)assert((int)S[i].size()==weight[i]);for(int i=0;i<NY;i++)assert((int)E[i].size()==wy[i]);}
// Greedy augmentation in decreasing source price. All source-prefix
// cumulative throughputs attain their individual maxflow ranks.
struct Match {int F;vector<int>used;};
Match prioritized(const vector<vector<int>>&adj,int nb,int q,int p,const vector<I>&price){int na=adj.size(),src=na+nb,sink=src+1;hd27::Flow f(sink+1);vector<int>order(na),arc(na);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int a,int b){return price[a]>price[b];});for(int i=0;i<na;i++){arc[i]=f.g[src].size();f.add(src,i,0);for(int j:adj[i])f.add(i,na+j,q*na+p*nb+1);}for(int j=0;j<nb;j++)f.add(na+j,sink,p);int F=0;for(int i:order){f.g[src][arc[i]].c=q;F+=f.maxflow(src,sink);}vector<int>used(na);for(int i=0;i<na;i++){used[i]=q-f.g[src][arc[i]].c;assert(0<=used[i]&&used[i]<=q);}assert(accumulate(used.begin(),used.end(),0)==F);return {F,move(used)};}
struct Row{vector<P> c;I reward=0;bool hetero=false;};
void pick(Row&best,vector<P>row,const vector<I>&x,bool het){I reward=0;for(auto [i,c]:row)reward+=I(c)*x[i];if(reward>best.reward)best={move(row),reward,het};}
void candidate(U a,int e,int b,int lane,const vector<I>&x,Row&best,I&better,I&tested){if(e<0||b<0)return;int v=yvar(e),w=(1-lane)*NS+b,g=iy[e],we=wy[e],wb=weight[b];auto blocks=hd27::conditionalInfo(a,outInfo[e],info[b]);if(blocks.empty())return;
 vector<vector<int>>adj;vector<int>cap;vector<I>price;bool ready=false;
 for(auto [p,q]:blocks){int A=q*we,B=p*wb,F=0;for(auto [u,z]:blocks)F+=min(q*u,p*z);assert(F>0&&F<=A&&F<=B);int cy=(SCALE*A+F-1)/F,cg=cy-SCALE,cb=(SCALE*B+F-1)/F;vector<P>old={{v,cy},{w,-cb}};if(cg)old.push_back({g,-cg});I baseline=I(cy)*x[v]-I(cb)*x[w]-I(cg)*x[g];pick(best,move(old),x,false);
 if(F==A||we*wb>512||I(SCALE*A/F)*x[v]-I(cb)*x[w]<=best.reward)continue;
 if(!ready){adj.resize(we);cap.resize(we);price.resize(we);for(int i=0;i<we;i++){auto o=outs[E[e][i]];assert(o.g==g);cap[i]=g;for(int j:{o.f,o.p1,o.p2})if(j>=0&&x[j]<x[cap[i]])cap[i]=j;price[i]=x[cap[i]];for(int j=0;j<wb;j++)if(mv(o.e,a,S[b][j]))adj[i].push_back(j);}ready=true;}
 auto m=prioritized(adj,wb,q,p,price);assert(m.F==F);map<int,int>left;for(int i=0;i<we;i++)if(m.used[i]<q)left[cap[i]]+=q-m.used[i];vector<P>row={{v,SCALE*A/F},{w,-cb}};I reward=I(SCALE*A/F)*x[v]-I(cb)*x[w];for(auto [j,k]:left){int c=(SCALE*k+F-1)/F;row.push_back({j,-c});reward-=I(c)*x[j];}tested++;better+=reward>baseline;pick(best,move(row),x,true);
 }
}
void generate(Writer&w,const vector<I>&x,int tries,int seed){init();vector<U>bs;for(U b=(1u<<K)-1;b<(1u<<(2*R));b=nextm(b))bs.push_back(b);I maxy=0;for(int i=0;i<NY;i++)maxy=max(maxy,x[yvar(i)]);
 for(int lane=0;lane<2;lane++){vector<Row>rows(sm.size());I better=0,tested=0;
 #pragma omp parallel for schedule(dynamic,128) reduction(+:better,tested)
 for(size_t j=0;j<sm.size();j++){U a=sm[j];auto s=stars[j];Row best;int f=s.f;if(lane&&value(x,s.g)>value(x,f))f=s.g;if(f>=0)pick(best,{{f,SCALE}},x,false);if(x[lane*NS+s.t]<maxy&&best.reward<I(SCALE)*maxy){U c=ALL^a;unsigned n=bs.size(),i=mix(a^mix(seed+lane))%n,step=(mix(a+seed+591)%n)|1;while(gcd(step,n)!=1)step+=2;for(int q=0;q<min(tries,(int)n)&&best.reward<I(SCALE)*maxy;q++){U b=_pdep_u32(bs[i],c),e=c^b;i=(i+step)%n;e^=1u<<(31-__builtin_clz(e));int bf=floorid[rankm(b)],bc=ceilid[rankm(b)];U ef=rnd(e,0),ec=rnd(e,1);int yf=ef&&allowed(ef)?yid[rankm(ef)]:-1,yc=ec&&allowed(ec)?yid[rankm(ec)]:-1;candidate(a,yf,bf,lane,x,best,better,tested);if(bc!=bf)candidate(a,yf,bc,lane,x,best,better,tested);if(yc!=yf){candidate(a,yc,bf,lane,x,best,better,tested);if(bc!=bf)candidate(a,yc,bc,lane,x,best,better,tested);}}}rows[j]=move(best);}
 vector<I>reward(NS);for(size_t j=0;j<sm.size();j++)reward[stars[j].t]+=rows[j].reward;vector<vector<P>>out(NS);I used=0;int nr=0;for(size_t j=0;j<sm.size();j++){int t=stars[j].t;if(reward[t]<=I(SCALE)*weight[t]*x[lane*NS+t])continue;auto&o=rows[j];out[t].insert(out[t].end(),o.c.begin(),o.c.end());used+=o.hetero;}
 for(int t=0;t<NS;t++)if(!out[t].empty()){out[t].push_back({lane*NS+t,-SCALE*weight[t]});w.row(move(out[t]));nr++;}cerr<<"WEIGHTED27 lane "<<lane<<" rows "<<nr<<" heterogeneous used "<<used<<" candidates improved "<<better<<"/"<<tested<<"\n";
 }
}
// Independent exhaustive tiny integer matching test.
void test(){mt19937 rng(27093);int count=0;for(int z=0;z<1200;z++){int na=1+rng()%4,nb=1+rng()%4,q=1+rng()%2,p=1+rng()%2;vector<vector<int>>adj(na);vector<I>price(na);for(int i=0;i<na;i++){price[i]=rng()%8;for(int j=0;j<nb;j++)if(rng()%2)adj[i].push_back(j);}auto got=prioritized(adj,nb,q,p,price);vector<int>load(nb);pair<int,I>best={0,0};auto rec=[&](auto&&self,int k,int f,I v)->void{if(k==na*q){best=max(best,make_pair(f,v));return;}int i=k/q;self(self,k+1,f,v);for(int j:adj[i])if(load[j]<p){load[j]++;self(self,k+1,f+1,v+price[i]);load[j]--;}};rec(rec,0,0,0);I score=0;for(int i=0;i<na;i++)score+=I(got.used[i])*price[i];assert(make_pair(got.F,score)==best);count++;}cout<<"WEIGHTED greedy exact maximum-flow / weighted objective exhaustive checks "<<count<<"\n";}
}
int main(int argc,char**argv){if(argc==2&&string(argv[1])=="test"){wr27::test();return 0;}if(argc!=7||atoi(argv[1])<3||atoi(argv[1])>9)return 2;prepare(atoi(argv[1]));vector<I>x(V);ifstream f(argv[3],ios::binary);f.read((char*)x.data(),8*V);assert(f&&f.peek()==EOF);for(auto a:x)assert(a>=0&&a<=1000000000);Writer w(argv[6]);wr27::generate(w,x,atoi(argv[4]),atoi(argv[5]));w.finish();}
