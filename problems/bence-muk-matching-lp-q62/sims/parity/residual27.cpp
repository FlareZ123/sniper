// A27: full or partial outside marginal, independently scaled other-star marginal.
#define main parity36_main
#include "parity_couple36.cpp"
#undef main
#include "density27.hpp"
const int Q=64;
vector<TI> outInfo;
void initOutside(){outInfo.resize(NY);for(int i=0;i<NY;i++){auto&v=outInfo[i];U a=ys[i];int p=0,j=0,w=1;for(int t=0;t<M;t++){p+=a>>t&1;v.pref[t]=p;v.run[t]=255;}for(int t=0;t<M;){if(!(a>>t&1)){t++;continue;}int l=t;while(t<M&&(a>>t&1))t++;int rr=t;if(rr==M)break;int len=rr-l+1;w*=len;for(int u=l;u<rr;u++){v.run[u]=j;v.before[u]=u-l+1;v.len[u]=len;}j++;}assert(w==wy[i]);}}
// For partial outside mass, charge the uncovered part to the known
// earliest-image gain upper bound g. This retains a homogeneous row.
struct Choice{int y=-1,b=-1,g=-1,cy=Q,cb=0,cg=0;I reward=0;};
void testCandidate(U a,int e,int b,int lane,const vector<I>&x,Choice&best){
 if(e<0||b<0)return;int v=yvar(e),w=(1-lane)*NS+b,g=iy[e];assert(g>=0);I upper=I(Q)*(x[v]-x[w]);if(upper<=best.reward&&x[v]<=x[g])return;
 auto blocks=hd27::conditionalInfo(a,outInfo[e],info[b]);
 for(auto [p,q]:blocks){int A=q*wy[e],B=p*weight[b],F=0;for(auto [u,vv]:blocks)F+=min(q*u,p*vv);assert(F>0&&F<=A&&F<=B);int cy=(Q*A+F-1)/F,cg=cy-Q,cb=(Q*B+F-1)/F;I reward=I(cy)*x[v]-I(cg)*x[g]-I(cb)*x[w];if(reward>best.reward)best={v,w,g,cy,cb,cg,reward};}
}
// Independently enumerate literal complement candidates, allowing the two
// fibre marginals to be coupled with unequal total capacities.
void reverseRows(Writer&w,const vector<I>&x,int tries,int seed){
 initOutside();vector<U> sm;for(U s=(1u<<K)-1;s<=ALL;s=nextm(s))sm.push_back(s);assert(sm.size()==stars.size());vector<U> bs;for(U b=(1u<<K)-1;b<(1u<<(2*R));b=nextm(b))bs.push_back(b);I maxy=0;for(int i=0;i<NY;i++)maxy=max(maxy,x[yvar(i)]);
 for(int lane=0;lane<2;lane++){
  vector<Choice> choices(sm.size());
  #pragma omp parallel for schedule(dynamic,512)
  for(size_t j=0;j<sm.size();j++){
   auto s=stars[j];U a=sm[j];Choice best;int f=s.f;if(lane&&value(x,s.g)>value(x,f))f=s.g;if(f>=0)best={f,-1,-1,Q,0,0,I(Q)*x[f]};
   if(x[lane*NS+s.t]<maxy&&best.reward<I(Q)*maxy){
    U c=ALL^a;unsigned n=bs.size(),i=mix(a^mix(seed+lane))%n,step=(mix(a+seed+591)%n)|1;while(gcd(step,n)!=1)step+=2;
    for(int q=0;q<min(tries,(int)n)&&best.reward<I(Q)*maxy;q++){
     U b=_pdep_u32(bs[i],c),e=c^b;i=(i+step)%n;e^=1u<<(31-__builtin_clz(e));int bf=floorid[rankm(b)],bc=ceilid[rankm(b)];
     U ef=rnd(e,0),ec=rnd(e,1);int yf=ef&&allowed(ef)?yid[rankm(ef)]:-1,yc=ec&&allowed(ec)?yid[rankm(ec)]:-1;
     testCandidate(a,yf,bf,lane,x,best);if(bc!=bf)testCandidate(a,yf,bc,lane,x,best);if(yc!=yf){testCandidate(a,yc,bf,lane,x,best);if(bc!=bf)testCandidate(a,yc,bc,lane,x,best);}
    }
   }
   choices[j]=best;
  }
  vector<I> reward(NS);for(size_t j=0;j<sm.size();j++)reward[stars[j].t]+=choices[j].reward;vector<vector<P>> rows(NS);I matched=0,partial=0,residual=0;int nr=0;
  for(size_t j=0;j<sm.size();j++){int t=stars[j].t;if(reward[t]<=I(Q)*weight[t]*x[lane*NS+t])continue;auto o=choices[j];if(o.y>=0)rows[t].push_back({o.y,o.cy});if(o.b>=0){rows[t].push_back({o.b,-o.cb});if(o.cg){assert(o.g>=0);rows[t].push_back({o.g,-o.cg});residual++;}matched++;partial+=o.cb>Q||o.cg>0;}}
  for(int t=0;t<NS;t++)if(!rows[t].empty()){rows[t].push_back({lane*NS+t,-Q*weight[t]});w.row(move(rows[t]));nr++;}
  cerr<<"REVERSE27 lane "<<lane<<" rows "<<nr<<" matched "<<matched<<" asymmetric "<<partial<<" residual "<<residual<<"\n";
 }
}
int main(int argc,char**argv){if(argc!=7||atoi(argv[1])<3||atoi(argv[1])>9)return 2;prepare(atoi(argv[1]));vector<I>x(V);ifstream f(argv[3],ios::binary);f.read((char*)x.data(),8*V);assert(f&&f.peek()==EOF);for(auto a:x)assert(a>=0&&a<=1000000000);Writer w(argv[6]);reverseRows(w,x,atoi(argv[4]),atoi(argv[5]));w.finish();}
