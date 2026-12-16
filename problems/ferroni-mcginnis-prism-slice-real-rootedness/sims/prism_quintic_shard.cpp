// Sharded, checkpointable driver for the exact interval certificate.
// A checkpoint is continuation state, not an independently validated proof object.
#define main monolithic_main
#include "prism_quintic_cert.cpp"
#undef main
#include <fstream>
#include <string>

int main(int argc,char**argv){
 if(argc!=8){fprintf(stderr,"usage: %s q chart grid ia ib node_budget checkpoint\n",argv[0]);return 1;}
 int q=atoi(argv[1]),chart=atoi(argv[2]),grid=atoi(argv[3]),ia=atoi(argv[4]),ib=atoi(argv[5]);
 long long budget=atoll(argv[6]);std::string path=argv[7];
 if((q!=10&&q!=11)||chart<0||chart>3||grid<1||S%grid||ia<0||ia>=grid||ib<0||ib>=grid||budget<1)return 1;
 Box init{I(0,S),I(0,S),I((S/grid)*ia,(S/grid)*(ia+1LL)),I((S/grid)*ib,(S/grid)*(ib+1LL))};
 if(chart<=1)init[1]=I(-S/4,S/4);
 std::vector<Node> stack{{init,0}};long long nodes=0,leaves=0;int maxd=0;
 std::ifstream in(path);if(in){
  std::string magic;int rq,rc,rg,ra,rb;size_t n;
  if(!(in>>magic>>rq>>rc>>rg>>ra>>rb>>nodes>>leaves>>maxd>>n)||magic!="Q5SHARDv1"||rq!=q||rc!=chart||rg!=grid||ra!=ia||rb!=ib||nodes<0||leaves<0||leaves>nodes||n>10000)return 4;
  stack.clear();for(size_t i=0;i<n;i++){Node p; if(!(in>>p.depth)||p.depth<0||p.depth>90)return 4;for(int j=0;j<4;j++){ll l,h;if(!(in>>l>>h)||l>h||l<init[j].l||h>init[j].h)return 4;p.b[j]=I(l,h);}stack.push_back(p);}
  // Binary DFS invariant: processed nodes = 2*leaves + pending - 1.
  if(nodes!=2*leaves+(long long)stack.size()-1)return 4;
 }
 auto save=[&](){std::ofstream o(path+".tmp",std::ios::trunc);o<<"Q5SHARDv1 "<<q<<' '<<chart<<' '<<grid<<' '<<ia<<' '<<ib<<' '<<nodes<<' '<<leaves<<' '<<maxd<<' '<<stack.size()<<'\n';for(auto&n:stack){o<<n.depth;for(auto x:n.b)o<<' '<<x.l<<' '<<x.h;o<<'\n';}o.close();if(!o||std::rename((path+".tmp").c_str(),path.c_str()))throw std::runtime_error("checkpoint write failed");};
 long long start=nodes;
 while(!stack.empty()&&nodes-start<budget){
  Node n=stack.back();stack.pop_back();int axis=0;
  if(certify(q,chart,n.b,axis)){nodes++;leaves++;maxd=std::max(maxd,n.depth);}
  else{ll md=n.b[axis].l+(n.b[axis].h-n.b[axis].l)/2;if(n.depth>=90||md<=n.b[axis].l||md>=n.b[axis].h){stack.push_back(n);save();fprintf(stderr,"FAIL unresolved depth or precision\n");return 2;}Node l=n,r=n;l.b[axis].h=md;r.b[axis].l=md;l.depth=r.depth=n.depth+1;stack.push_back(l);stack.push_back(r);nodes++;}
  if(nodes%100000==0)save();
 }
 save();printf("%s q=%d chart=%d grid=%d ia=%d ib=%d nodes=%lld leaves=%lld maxdepth=%d pending=%zu\n",stack.empty()?"PASS":"CHECKPOINT",q,chart,grid,ia,ib,nodes,leaves,maxd,stack.size());
 return stack.empty()?0:3;
}
