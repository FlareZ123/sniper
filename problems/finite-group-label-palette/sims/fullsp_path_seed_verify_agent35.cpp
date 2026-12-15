// Independent seed coverage for the all-order relay-path quotient.
// Ordinary exact closure/final checks are done by fullsp_verify_agent35.cpp separately.
#define main ordinary_fullsp_verifier_main
#include "fullsp_verify_agent35.cpp"
#undef main
int main(int argc,char**argv){
 require(argc==3,"usage: pathseed_verify parity cert");pi=stoi(argv[1]);require(pi==0||pi==1,"parity");modk=pi?4:2;
 ifstream f(argv[2]);string line;getline(f,line);int p0,round;long long ns,np;unsigned long long nt;
 require(sscanf(line.c_str(),"DONE pi=%d S=%lld P=%lld tests=%llu round=%d",&p0,&ns,&np,&nt,&round)==5&&p0==pi,"header");
 long long counts[2]={};while(getline(f,line)){istringstream in(line);char c;int key;require(bool(in>>c>>key)&&(c=='S'||c=='P')&&key>=0&&key<4096,"row key");K k=decode(key);require(encode(k)==key&&k.k<modk,"metadata");Mask m{};for(U &v:m){int x;require(bool(in>>x)&&x>=0&&x<=65535,"row");v=x;}string extra;require(!(in>>extra),"extra");int i=c=='P';fam[i][key].push_back(m);++counts[i];}
 require(counts[0]==ns&&counts[1]==np,"count");tree.reserve(2*(ns+np));for(int i=0;i<2;i++)for(int k=0;k<4096;k++)root[i][k]=build(fam[i][k],0,fam[i][k].size());
 int cases=0,checks=0,missing=0;
 for(int len=1;len<=3;len++)for(int j=-1;j<=len;j++)for(int sig=0;sig<=(j>=0);sig++)for(int dc=0;dc<=(j>=0);dc++)for(int nu=0;nu<(1<<len);nu++){
  // Literal signed core bits and all allowed decoration residues; compute
  // color, edge, negative and sign parity from actual representatives.
  int color[5]={},C=0,N=0,E=len+1,S=sig;
  for(int e=0;e<=len;e++)color[e+1]=color[e]^(e==j?dc:1);
  int k=0;
  for(int i=1;i<=len;i++){bool cycle=!pi&&(j==i-1||j==i);k+=cycle?4:2;C+=cycle?2:1;N++;E+=pi?1:cycle?4:2;S+=cycle;}
  // Each even cycle decoration has one negative passive edge as well as
  // complementary rigid negative loops; its total negative indicator is 1.
  // C counts actual colors: a pair or four-vertex decoration always has
  // exactly one or two of color one, regardless of center color.
  K key{1,1,j==0,j==len,color[len+1],0,j<0,k%modk,(C+S+N)%2,(E+C+S)%2,0};
  Mask m{};
  for(int bits=0;bits<(1<<(len+1));bits++){
   int left[4]={},right[4]={};for(int e=0;e<=len;e++){left[e]=(bits>>e)&1;right[e]=left[e]^(e==j?sig:0);}
   bool ok=true;for(int i=1;i<=len;i++)if(right[i-1]!=left[i])ok=false;if(!ok)continue;
   int choices=1;for(int i=0;i<len;i++)choices*=pi?2:3;
   for(int z=0;z<choices;z++){int a=z,R[5]={};for(int i=1;i<=len;i++){int v=(a%(pi?2:3))+(pi?0:1);a/=pi?2:3;R[i]=mod4(1+right[i-1]+left[i]+2*((nu>>(i-1))&1)+v);}
    for(int s=0;s<4;s++)for(int t=0;t<4;t++){R[0]=s;R[len+1]=t;bool good=true;for(int e=0;e<=len;e++)if(e!=j&&R[e]==R[e+1])good=false;if(good)put(m,s,t,left[0],right[len]);}
   }
  }
  for(int kind=0;kind<2;kind++){++checks;if(!cover(kind,key,m)){++missing;cerr<<"UNCOVERED seed len="<<len<<" passive="<<j<<" sign="<<sig<<" color="<<dc<<" negative="<<nu<<" kind="<<kind<<" key="<<encode(key)<<"\n";}}
  ++cases;
 }
 cout<<"PATH SEED CHECK pi="<<pi<<" physical representatives="<<cases<<" coverage checks="<<checks<<" missing="<<missing<<"\n";return missing?2:0;
}
